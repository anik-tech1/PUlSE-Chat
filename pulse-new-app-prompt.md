# Pulse — Flutter + Appwrite Chat App Prompt (New, Starting from Scratch) (Refined)

## Overview

Build **Pulse**, a real-time chat application with adaptive presence intelligence. The app features real-time messaging, typing indicators, delivery states (sent/delivered/read), presence circles with 3 visibility tiers, and a local heuristic engine that predicts reply probability using 5 weighted factors (defined explicitly in [Local Heuristic Engine](#local-heuristic-engine-reply-probability) below — the original spec named this feature but never defined the factors, which is the most distinctive part of the app).

- **Backend:** Appwrite Cloud (Database/TablesDB, Auth, Realtime, Cloud Functions, Storage, Messaging)
- **Frontend:** Flutter (latest stable) / Dart (latest stable matching Flutter's bundled SDK)
- **State Management:** Riverpod
- **Local Storage:** Hive
- **Push Notifications:** Firebase Cloud Messaging via Appwrite Messaging

> **Before starting:** run `flutter pub outdated` / check pub.dev for current versions of every package below. Package versions go stale fast; treat the versions in this doc as a starting point, not gospel, and resolve them to whatever's actually current and mutually compatible at build time.

---

## Tech Stack & Dependencies

```yaml
name: pulse
version: 1.0.0+1
environment:
  sdk: ^3.13.0

dependencies:
  flutter:
    sdk: flutter
  flutter_riverpod: ^3.4.2
  appwrite: ^25.4.0
  hive: ^2.2.3
  hive_flutter: ^1.1.0
  firebase_core: ^3.12.1
  firebase_messaging: ^15.2.5
  cached_network_image: ^3.4.1
  timeago: ^3.7.0
  gap: ^3.0.1
  cupertino_icons: ^1.0.8
  freezed_annotation: ^3.1.0
  json_annotation: ^4.12.0
  uuid: ^4.5.1
  intl: ^0.20.2

dev_dependencies:
  flutter_test:
    sdk: flutter
  build_runner: ^2.16.0
  freezed: ^3.1.0        # was pinned to a 4.0.0-dev prerelease against
                          # freezed_annotation ^3.1.0 — that's a mismatched,
                          # prerelease pin and will likely break codegen.
                          # freezed_annotation ^3.1.0 already supports the
                          # `abstract class` sealed syntax used below, so
                          # there's no need for a dev/4.x prerelease. Pin
                          # both packages to the same stable major line.
  json_serializable: ^6.14.1
  flutter_lints: ^6.0.0
```

**Fix applied:** `freezed` and `freezed_annotation` must be on the same compatible major version. Confirm the exact current stable pair on pub.dev before generating code — a mismatch here is the single most common cause of `build_runner` failures in Freezed projects.

---

## Appwrite Project Setup

1. Create project **"Pulse"** on [cloud.appwrite.io](https://cloud.appwrite.io).
2. Get **Project ID** and **API Endpoint** from Settings → General.
3. Add platforms:
   - Android: package name `com.anik.pulsechat`
   - iOS: bundle ID `com.anik.pulsechat`
4. Create a database named **"Pulse"** with ID `pulse`.
5. Create a Storage bucket `chat_media` (see [File & Media Storage](#file--media-storage)).
6. Create **one Team per conversation** at runtime (see [Permissions & Security Model](#permissions--security-model) — this replaces ad-hoc "members can read" language from the original spec with something Appwrite can actually enforce).
7. Create an API key with scopes: `databases.read`, `databases.write`, `users.read`, `users.write`, `functions.execute`, `messaging.read`, `messaging.write`, `teams.read`, `teams.write`, `files.read`, `files.write`.
   - **Reserve this static key for local scripts/migrations only.** Cloud Functions should use the dynamic, function-scoped API key Appwrite injects automatically at runtime (typically via an env var such as `APPWRITE_FUNCTION_API_KEY`) rather than embedding the long-lived key — check current Appwrite function docs for the exact variable name, since this has changed across versions.

---

## Permissions & Security Model *(new section — the original spec described access informally as "members can read" without a mechanism)*

Appwrite permissions are **static permission strings attached to each row**, not live queries — "members of the conversation can read" isn't self-enforcing. Two viable approaches:

**Recommended: Appwrite Teams, one per conversation.**
- On conversation creation, create a Team with `teamId = conversation.$id`.
- Add each member as a team member (role `owner` for admins, `member` otherwise), mirroring `conversation_members`.
- Set row permissions on `conversations`, `messages`, `typing_status` rows to `Permission.read(Role.team(teamId))` and scoped `Permission.update(...)` for senders/admins.
- When membership changes (add/remove), update the Team's membership — permissions then update automatically for all rows tied to that team, no per-row rewrite needed.
- `conversation_members` stays as an app-level metadata table (role, muted, last_read_seq) — Teams handle the actual access control; the table doesn't need to double as the security layer.

**Alternative (avoid unless Teams don't fit):** explicitly list every member's permission string on every row and rewrite them via a Cloud Function whenever membership changes. This is more fragile — permissions can drift out of sync with membership if a step fails — so only use it if there's a hard reason not to use Teams.

---

## Database Schema (Appwrite TablesDB)

> Note on terminology: this spec uses TablesDB naming (tables/rows) for schema, but Realtime channel paths and older SDK methods may still reference "collections/documents" depending on your SDK version — verify which naming your `appwrite` package version expects and use it **consistently** across schema setup, queries, and Realtime subscriptions. Don't mix both in the same codebase.

### Table: `users`
| Column | Type | Attributes | Notes |
|---|---|---|---|
| $id | varchar | primary key | Auth user ID (same as Appwrite Auth user ID) |
| username | varchar | unique, fulltext index | 3–30 chars |
| display_name | varchar | | 1–50 chars |
| avatar_url | varchar | nullable | URL to avatar |
| bio | text | | Default empty string |
| status | enum | `online`, `offline`, `away` | Default `offline` |
| last_active_at | datetime | | ISO 8601 |
| status_message | text | nullable | Custom status text |
| read_receipts_enabled | boolean | | Default `true` |
| typing_indicators_enabled | boolean | | Default `true` |
| fcm_token | text | nullable | FCM device token |
| created_at | datetime | | ISO 8601 |
| updated_at | datetime | | ISO 8601 |

Row Security: Enabled. Users can read all rows, update only their own row.

### Table: `conversations`
| Column | Type | Attributes | Notes |
|---|---|---|---|
| $id | varchar | primary key | UUID |
| type | enum | `direct`, `group` | |
| name | text | nullable | Group name or null for direct |
| avatar_url | text | nullable | |
| created_by | relationship | → `users.$id`, many-to-one, one-way | Who created the conversation |
| last_message_text | text | nullable | Cached last message preview |
| last_message_at | datetime | nullable | ISO 8601 |
| message_seq_counter | integer | Default 0 | **Added.** Atomic counter for sequence numbers — see [Cloud Functions](#appwrite-cloud-functions) |
| created_at | datetime | | |
| updated_at | datetime | | |

Row Security: Enabled via Team (see Permissions section). Members of the Team can read; admins can update.

### Table: `conversation_members`
| Column | Type | Attributes | Notes |
|---|---|---|---|
| $id | varchar | primary key | UUID (client-generated via `ID.unique()`) |
| conversation_id | relationship | → `conversations.$id`, cascade delete | |
| user_id | relationship | → `users.$id`, cascade delete | |
| role | enum | `admin`, `member` | Default `member` |
| muted | boolean | | Default `false` |
| last_read_seq | integer | | Default 0 |
| joined_at | datetime | | |

Unique index on `(conversation_id, user_id)`.
Row Security: Enabled. Members can read; admins can create/update/delete.

### Table: `messages`
| Column | Type | Attributes | Notes |
|---|---|---|---|
| $id | varchar | primary key | UUID |
| conversation_id | relationship | → `conversations.$id`, cascade delete | |
| sender_id | relationship | → `users.$id` | |
| content | text | | Message body, or Storage file `$id` for media |
| content_type | enum | `text`, `image`, `file` | Default `text` |
| reply_to | varchar | nullable | ID of message being replied to |
| sequence_number | integer | | Assigned atomically — see Cloud Functions |
| client_timestamp | datetime | | When client created the message |
| server_timestamp | datetime | | When server received it |
| edited_at | datetime | nullable | |
| deleted_at | datetime | nullable | Soft delete |
| reactions | text | | JSON string: `{"👍":["user1","user2"], "❤️":["user3"]}` — fine for MVP; if reaction fan-out gets large, revisit as its own table to avoid hitting row size limits |
| created_at | datetime | | |

Index: composite on `(conversation_id, sequence_number)`.
Row Security: Enabled. Conversation members (via Team) can read. Sender can update own messages.

### Table: `delivery_state`
| Column | Type | Attributes |
|---|---|---|
| $id | varchar | primary key |
| message_id | relationship | → `messages.$id`, cascade delete |
| recipient_id | relationship | → `users.$id`, cascade delete |
| status | enum | `pending`, `sent`, `delivered`, `read` |
| sent_at | datetime | nullable |
| delivered_at | datetime | nullable |
| read_at | datetime | nullable |

Unique index on `(message_id, recipient_id)`.
Row Security: Enabled. Recipients can read/update their own delivery states.

### Table: `typing_status`
| Column | Type | Attributes | Notes |
|---|---|---|---|
| $id | varchar | primary key | UUID |
| conversation_id | relationship | → `conversations.$id`, cascade delete | |
| user_id | relationship | → `users.$id`, cascade delete | |
| is_typing | boolean | | Default `false` |
| expires_at | datetime | | Set 5s in the future on write; enforced by `cleanup_typing` function, not a native TTL |
| updated_at | datetime | | |

Unique index on `(conversation_id, user_id)`.
Row Security: Enabled. Conversation members can read/update. Writes should be **debounced client-side** (see `core/utils/debouncer.dart`) to avoid spamming a write per keystroke.

### Table: `presence_circles`
| Column | Type | Attributes | Notes |
|---|---|---|---|
| $id | varchar | primary key | UUID |
| user_id | relationship | → `users.$id`, cascade delete | Circle owner |
| name | text | | Circle name (e.g., "Close Friends") |
| visibility | enum | `full`, `limited`, `hidden` | Default `limited` |
| created_at | datetime | | |

Row Security: Enabled. Owner can read/create/update/delete.

### Table: `circle_members`
| Column | Type | Attributes |
|---|---|---|
| $id | varchar | primary key |
| circle_id | relationship | → `presence_circles.$id`, cascade delete |
| contact_id | relationship | → `users.$id`, cascade delete |
| added_at | datetime |

Unique index on `(circle_id, contact_id)`.
Row Security: Enabled. Circle owner can read/create/delete.

---

## File & Media Storage *(new section — schema had `content_type: image/file` with no upload path)*

1. Create Storage bucket `chat_media`.
   - Max file size: e.g. 15 MB.
   - Allowed extensions: `jpg, jpeg, png, gif, webp, pdf, mp4, mov` (adjust as needed).
   - Permissions: same Team-based model as conversations — file readable by the conversation Team, writable by the uploader.
2. **Upload flow:**
   - Client compresses images client-side before upload (skip for `file` type).
   - `storage.createFile(bucketId: 'chat_media', fileId: ID.unique(), file: ...)`.
   - Store the returned file `$id` in `messages.content`; set `content_type` accordingly.
   - Render via `storage.getFilePreview(...)` for thumbnails and `storage.getFileView(...)` for full view, wrapped in `cached_network_image`.
3. Deleting a message with `content_type != text` should also delete the underlying Storage file (or leave it orphaned intentionally with a periodic cleanup function — decide and document which).

---

## Authentication

**Sign Up Flow**
1. User enters: display name, username, email, password.
2. `account.create(userId: ID.unique(), email: email, password: password, name: displayName)`.
3. Create user profile row in `users` table with `$id` matching the Appwrite Auth user ID.
4. `account.createEmailPasswordSession(email: email, password: password)` to auto-login.
5. Register push target: `account.createPushTarget(targetId: ID.unique(), identifier: fcmToken)`.

**Sign In Flow**
1. `account.createEmailPasswordSession(email: email, password: password)`.
2. Fetch user profile from `users` table.
3. Update `status` to `online`.

**Sign Out Flow**
1. Update `status` to `offline` in `users` table.
2. `account.deleteSessions()`.

**Auth State**
- On app start, call `account.get()` to check if a session exists.
- Session exists → `HomeScreen`. No session → `LoginScreen`.
- Prefer Appwrite Realtime on the `account` channel over polling where available; fall back to a 30s poll only if Realtime account-channel support isn't available in your SDK version.

---

## Appwrite Config

```dart
class AppwriteConfig {
  static const String endpoint = String.fromEnvironment(
    'APPWRITE_ENDPOINT',
    defaultValue: 'https://cloud.appwrite.io/v1',
  );

  static const String projectId = String.fromEnvironment(
    'APPWRITE_PROJECT_ID',
    defaultValue: '<YOUR_PROJECT_ID>',
  );

  static const String databaseId = 'pulse';
  static const String mediaBucketId = 'chat_media';
}
```

Pass `--dart-define=APPWRITE_ENDPOINT=... --dart-define=APPWRITE_PROJECT_ID=...` at build time rather than committing real values; keep any long-lived API keys out of the Flutter client entirely (they belong only in Cloud Functions / server-side scripts).

---

## Appwrite Cloud Functions

Create 4 Dart Cloud Functions in `appwrite/functions/`. Runtime should track the same Dart language version as the app's SDK constraint — the original spec listed the app on Dart `^3.13.0` but functions on `Dart 3.11`; pick whatever current Appwrite Dart runtime tag is closest to (and not older than) the app's SDK.

### Function 1: `update_sequence`
**Purpose:** Assigns the next `sequence_number` and inserts a message.
**Trigger:** HTTP request (SDK method invoke).

**Fix — atomicity:** read-latest-then-increment has a race condition when two clients send simultaneously and can produce duplicate/skipped sequence numbers. Instead:
1. Use `conversations.message_seq_counter` and an **atomic increment operation** on that numeric field (check current Appwrite SDK docs for the exact atomic-increment method name — this capability has shipped under different names across versions) rather than read-then-write.
2. Take the returned post-increment value as `sequence_number`.
3. Insert the message row with that sequence number.
4. Update `conversations.last_message_text` / `last_message_at`.
5. Return the message row and sequence number.
   - If no atomic increment primitive is available in your SDK version, fall back to an optimistic retry loop (read → attempt write → on conflict, re-read and retry with backoff) rather than a naive single read-then-write.

Request body:
```json
{
  "conversation_id": "string",
  "content": "string",
  "content_type": "text",
  "reply_to": "string|null"
}
```
Response:
```json
{
  "message": { "...": "document" },
  "sequence_number": 42,
  "server_timestamp": "2026-08-17T..."
}
```

### Function 2: `transition_delivery`
**Purpose:** Transitions delivery state for messages (`mark_delivered` / `mark_read`).

**`mark_delivered`:**
1. Get current user ID.
2. Find `delivery_state` rows where `recipient_id = user`, `status = sent`, `message_id IN [provided list]`.
3. Update to `status: delivered`, `delivered_at: now`.

**`mark_read`:**
1. Get current user ID.
2. Get latest `sequence_number` in the conversation.
3. Update `conversation_members.last_read_seq` to that sequence.
4. Find `delivery_state` rows where `recipient_id = user`, `status = delivered`, and the message's `sequence_number <= latest`.
5. Update to `status: read`, `read_at: now`.

### Function 3: `cleanup_typing`
**Purpose:** Deletes expired `typing_status` rows.
**Trigger:** CRON schedule, every 30s.
1. Find `typing_status` rows where `expires_at < now()`.
2. Delete them.

### Function 4: `notify_new_message` *(new — original spec registered FCM tokens but never sent anything)*
**Purpose:** Sends a push notification on new messages.
**Trigger:** Database event, `databases.pulse.collections.messages.documents.create` (or the TablesDB-equivalent row-create event — match whatever event naming your Appwrite version uses).
1. Load the new message and its conversation.
2. Look up conversation members, excluding the sender and anyone with `muted = true` for that conversation.
3. For each remaining member with a registered push target, send via Appwrite Messaging (`messaging.createPush` or current equivalent):
   - Title: sender's `display_name`.
   - Body: truncated `content` (skip/replace for non-text `content_type`, e.g. "📷 Photo").
   - Data payload: `{ conversation_id, message_id }` for deep-linking the tap back into `ChatScreen`.
4. Respect `read_receipts_enabled`/notification-relevant privacy settings if you extend this later.

---

## Realtime Subscriptions

> Use whichever channel-naming convention (`collections.../documents` vs `tables.../rows`) matches your SDK version — pick one and use it consistently everywhere, including the schema section above.

**Message Stream**
```dart
realtime.subscribe(
  'databases.pulse.collections.messages.documents',
  (response) {
    // Filter events by conversation_id
    // Parse document data into Message model
  },
);
```

**Typing Status Stream**
```dart
realtime.subscribe(
  'databases.pulse.collections.typing_status.documents',
  (response) {
    // Filter by conversation_id, is_typing=true, exclude self
    // Client-side expiry check as a backstop between cleanup_typing runs
  },
);
```

**Delivery State Stream**
```dart
realtime.subscribe(
  'databases.pulse.collections.delivery_state.documents',
  (response) {
    // Filter by recipient_id = current user
  },
);
```

**Conversation List Stream**
```dart
realtime.subscribe(
  'databases.pulse.collections.conversations.documents',
  (response) {
    // Re-fetch full conversation list on any change
  },
);
```

---

## Local Heuristic Engine: Reply Probability *(fully specified — this was named but undefined in the original spec)*

Produces a 0–1 score per contact, computed **entirely on-device** from locally cached interaction history (`local/reply_metrics.dart`, a Hive model), then mapped to the three badge states already named in the UI spec (`ReplyProbabilityBadge`).

### `ReplyMetrics` (Hive model)
```dart
class ReplyMetrics {
  String contactId;
  int totalMessagesSent;          // messages you sent to this contact
  int totalRepliesReceived;       // of those, how many got a reply
  List<int> replyLatenciesMs;     // rolling window (e.g. last 50) of time-to-reply
  List<int> activeHourHistogram;  // length 24, counts of contact's message activity per hour
  DateTime? lastInteractionAt;
  DateTime updatedAt;
}
```

### The 5 weighted factors

| # | Factor | Weight | What it measures |
|---|---|---|---|
| 1 | **Historical response rate** | 0.30 | `totalRepliesReceived / totalMessagesSent` over a rolling window — has this contact generally replied to you? |
| 2 | **Response latency fit** | 0.25 | Where "time since your last message" falls in this contact's own historical reply-latency distribution (percentile). Recently sent + contact usually replies fast → high score; long past their typical window → lower. |
| 3 | **Time-of-day / day affinity** | 0.20 | How current local time compares to the contact's `activeHourHistogram` — are they usually active right now? |
| 4 | **Current presence signal** | 0.15 | `online` = 1.0, `away` = 0.5, `offline` = 0.15 (offline isn't zero — people do reply later, just less predictably right now). |
| 5 | **Conversation momentum** | 0.10 | Density of back-and-forth messages in the last ~30 minutes / N messages — active conversations are more likely to get an immediate reply than cold ones. |

```
score = 0.30·responseRate + 0.25·latencyFit + 0.20·timeAffinity
      + 0.15·presenceSignal + 0.10·momentum
```

### Badge mapping (matches existing UI spec labels)
- `score ≥ 0.66` → **"Likely to reply"**
- `0.33 ≤ score < 0.66` → **"May reply"**
- `score < 0.33` → **"Unlikely soon"**

Only computed/shown for **offline direct contacts** per the original UI spec (online contacts don't need a prediction). Metrics update locally whenever `delivery_state` or `messages` streams report a new reply from that contact — no server round-trip needed, and nothing about this scoring leaves the device.

---

## Freezed Models

All models use `@JsonKey(name: 'snake_case')` for Appwrite field mapping, using the `abstract class` sealed syntax (supported from Freezed ^2.5.0 onward — see the dependency fix above; a 4.x dev prerelease is not required for this syntax).

*(AppUser, Conversation, Message model definitions — unchanged from original spec, they were correct.)*

`PresenceCircle`, `TypingStatus`, `DeliveryState` — follow the same pattern.

---

## Project Structure

```
lib/
├── main.dart
├── firebase_options.dart
│
├── core/
│   ├── constants/
│   │   ├── app_colors.dart
│   │   ├── app_text_styles.dart
│   │   └── appwrite_config.dart
│   ├── theme/
│   │   └── app_theme.dart
│   └── utils/
│       ├── date_utils.dart
│       ├── debouncer.dart              # used for typing_status writes AND search input
│       └── id_generator.dart
│
├── local/
│   ├── cached_message.dart             # Hive model for offline message cache
│   ├── hive_adapters.dart
│   └── reply_metrics.dart              # Hive model for heuristic engine (defined above)
│
├── models/
│   ├── user.dart
│   ├── conversation.dart
│   ├── message.dart
│   ├── presence_circle.dart
│   ├── typing_status.dart
│   ├── delivery_state.dart
│   └── *.g.dart
│
├── providers/
│   ├── auth/auth_provider.dart
│   ├── conversations/conversation_provider.dart
│   ├── local/heuristic_provider.dart
│   ├── messages/message_provider.dart
│   ├── appwrite/appwrite_provider.dart
│   └── typing/typing_provider.dart
│
├── screens/
│   ├── auth/login_screen.dart
│   ├── auth/signup_screen.dart
│   ├── chat/chat_screen.dart
│   ├── circles/circle_list_screen.dart
│   ├── home/home_screen.dart
│   └── settings/settings_screen.dart
│
├── services/
│   ├── local/heuristic_engine.dart     # implements the 5-factor formula above
│   ├── media/storage_service.dart      # NEW — upload/preview for chat_media bucket
│   ├── presence/presence_service.dart
│   ├── push/push_service.dart          # NEW — FCM token registration + notification tap routing
│   └── typing/typing_service.dart
│
└── widgets/
    ├── chat/chat_input.dart
    ├── chat/message_bubble.dart
    ├── chat/typing_indicator.dart
    ├── common/status_dot.dart
    └── presence/reply_probability_badge.dart

appwrite/
├── functions/
│   ├── update_sequence/{lib/main.dart, pubspec.yaml}
│   ├── transition_delivery/{lib/main.dart, pubspec.yaml}
│   ├── cleanup_typing/{lib/main.dart, pubspec.yaml}
│   └── notify_new_message/{lib/main.dart, pubspec.yaml}   # NEW
└── migrations/
    └── 001_initial_schema.sql
```

---

## Non-Functional Requirements *(new section)*

**Pagination**
- Messages: `Query.orderDesc('sequence_number')`, `Query.limit(30)`, `Query.cursorAfter(lastId)` — load older messages as the user scrolls up.
- Conversations: order by `last_message_at` desc with the same limit/cursor pattern.

**Offline behavior**
- On cold start, render from Hive (`cached_message.dart`) instantly, then reconcile against Realtime + a fresh fetch.
- Server `sequence_number` is the source of truth for ordering; dedupe by `$id`.
- Outgoing messages get an optimistic local "pending" row (clock icon, per the delivery-status icon set already in the UI spec) with a local outbox in Hive; retry `update_sequence` with exponential backoff on failure.

**Platform setup checklist**
- Android: `google-services.json` in `android/app/`, notification channel configured, `minSdkVersion` compatible with `firebase_messaging`.
- iOS: `GoogleService-Info.plist` added, APNs auth key uploaded to Firebase, Push Notifications + Background Modes (remote notification) capabilities enabled, `Podfile` platform version matches Firebase pod requirements.

**Secrets**
- No long-lived API key in the client. `--dart-define` for endpoint/project ID. Cloud Functions use their injected runtime credentials.

---

## UI Specifications

*(Unchanged from original — color palette, typography, and all screen specs were internally consistent and complete. Reproduced as-is below.)*

### Color Palette (Dark Theme Only)
| Name | Hex | Usage |
|---|---|---|
| primary | #6366F1 | Indigo-500, main accent |
| primaryLight | #818CF8 | Indigo-400 |
| primaryDark | #4F46E5 | Indigo-600 |
| background | #0F172A | Slate-900, scaffold bg |
| surface | #1E293B | Slate-800, cards, appbar |
| surfaceLight | #334155 | Slate-700, input fields |
| textPrimary | #F8FAFC | Slate-50, main text |
| textSecondary | #94A3B8 | Slate-400, muted text |
| textHint | #64748B | Slate-500, timestamps |
| online | #22C55E | Green-500 |
| away | #FBBF24 | Amber-400 |
| offline | #6B7280 | Gray-500 |
| error | #EF4444 | Red-500 |
| divider | #334155 | Slate-700 |

### Typography (Inter Font)
| Style | Size | Weight | Color |
|---|---|---|---|
| h1 | 32px | bold | textPrimary |
| h2 | 24px | bold | textPrimary |
| h3 | 20px | w600 | textPrimary |
| bodyLarge | 16px | normal | textPrimary |
| bodyMedium | 14px | normal | textPrimary |
| bodySmall | 12px | normal | textSecondary |
| messageText | 15px | normal | textPrimary (height: 1.4) |
| label | 12px | w600 | textSecondary (letterSpacing: 0.5) |
| button | 16px | w600 | white |

### Screens

**Login Screen:** Centered form, max width 400. 80×80 indigo rounded-square logo with chat bubble icon. Title "Welcome to Pulse", subtitle "Real-time chat with adaptive presence". Fields: Email (`@` validation), Password (min 6 chars, visibility toggle). Full-width "Sign In" button with loading state. "Don't have an account? Sign Up" link.

**Sign Up Screen:** Transparent AppBar with back button. Indigo chat bubble icon. Title "Create Account". Fields: Display Name, Username (min 3 chars), Email, Password (min 6 chars). Red error banner. Full-width "Sign Up" button with loading state.

**Home Screen:** Header "Pulse" + search icon. FAB (indigo circle, +) opens New Chat bottom sheet. Bottom `NavigationBar`: Chats / Circles / Settings with indigo indicator. Conversation list: leading CircleAvatar (first letter) + StatusDot; title = display name (bold if unread) + ReplyProbabilityBadge for offline direct contacts; subtitle = last message preview (1 line, ellipsis); trailing = time-ago (indigo if unread) + unread count pill.

**New Chat Bottom Sheet:** `DraggableScrollableSheet` (0.7 initial, 0.9 max). Drag handle, "New Chat" title. Search field (min 2 chars to trigger search). User list: avatar, display name, @username. Tap → create conversation → navigate to chat.

**Chat Screen:** AppBar with avatar + name + typing indicator (or "Online"). Placeholder actions: phone, video, more. Reverse `ListView`, messages grouped by sender (avatar on first-in-group). Bubble: rounded top, pointed bottom near sender; own messages indigo/white, others surface/textPrimary. Reply preview inside bubble (darker bg). Timestamp + delivery status icon (clock/sent/delivered/read). Reaction pills with counts. Reply preview bar above input ("Replying to X" + close). Animated typing dots. Input bar: attach (placeholder), multi-line TextField ("Type a message..."), mic (placeholder), indigo circular send button. Long-press message → bottom sheet: 6 quick-react emojis + Reply + Edit (own) + Delete (own).

**Circles Screen:** Header "Presence Circles" + add icon. Description: "Control who sees your online status and activity". Cards: visibility icon (colored by tier) + name + visibility badge + member count. Empty state: circle icon + "No circles yet". Create dialog: name input + visibility dropdown (Full/Limited/Hidden).

**Settings Screen:** Profile section (avatar, display name, @username). Privacy section: 3 switch tiles (Show Online Status, Read Receipts, Typing Indicators) + Presence Circles link. Account section: Change Password (placeholder) + Delete Account.
