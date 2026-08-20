# Pulse

Real-time chat with adaptive presence intelligence.

Pulse is a Flutter-based messaging app powered by Appwrite, featuring real-time messaging, typing indicators, delivery states, presence circles, and a unique on-device heuristic engine that predicts reply probability.

---

## Features

### Real-Time Messaging
- Send and receive messages instantly via Appwrite Realtime
- Reply-to threading with preview bar
- Edit and soft-delete your own messages
- Emoji reactions on messages
- Offline message caching for instant cold-start rendering

### Typing Indicators
- Real-time typing status with debounced writes (3s debounce)
- Animated bouncing dots indicator
- Auto-expiring status rows via Cloud Function

### Delivery States
- Four states: **pending** / **sent** / **delivered** / **read**
- Visual indicators: clock, single check, double check, blue double check
- Server-side transitions via Cloud Function

### Presence System
- Three statuses: **online** / **away** / **offline**
- Presence circles with 3 visibility tiers: full, limited, hidden
- Privacy toggles for online status, read receipts, and typing indicators

### Reply Probability Engine
A fully on-device heuristic engine that predicts how likely a contact is to reply, using 5 weighted factors:

| Factor | Weight | Description |
|---|---|---|
| Historical response rate | 0.30 | Replies received / messages sent over a rolling window |
| Response latency fit | 0.25 | Where current time falls in the contact's reply-latency distribution |
| Time-of-day affinity | 0.20 | How current time compares to the contact's activity histogram |
| Current presence signal | 0.15 | online=1.0, away=0.5, offline=0.15 |
| Conversation momentum | 0.10 | Density of recent back-and-forth messages |

**Badge mapping:**
- Green: "Likely to reply" (score >= 0.66)
- Yellow: "May reply" (0.33 <= score < 0.66)
- Gray: "Unlikely soon" (score < 0.33)

### Authentication
- Email/password sign up and sign in
- Auto-login with session persistence
- Change password and delete account

### Conversation List
- Ordered by last message time
- Unread count badges
- Reply probability badges for offline contacts
- Pull-to-refresh and auto-refresh every 30s
- Real-time updates via subscriptions

### Settings
- Profile management
- Privacy controls
- Presence circles management
- Account actions (change password, sign out, delete account)

---

## Tech Stack

| Layer | Technology |
|---|---|
| Frontend | Flutter / Dart ^3.13.0 |
| State Management | Riverpod |
| Backend | Appwrite Cloud (Auth, Database, Realtime, Storage, Messaging) |
| Local Storage | Hive |
| Code Generation | Freezed, JSON Serializable |

---

## Project Structure

```
lib/
├── main.dart                        # Entry point
├── core/
│   ├── constants/                   # Colors, text styles, Appwrite config
│   ├── theme/                       # Dark theme definition
│   └── utils/                       # Date formatting, debouncer, ID generator
├── local/                           # Hive models and adapters
├── models/                          # Freezed data models
├── providers/                       # Riverpod providers and notifiers
├── screens/                         # UI screens (auth, chat, home, settings, circles)
├── services/                        # Service layer (Appwrite, local, presence, typing, etc.)
└── widgets/                         # Reusable UI components
```

---

## Prerequisites

- Flutter SDK (stable channel, Dart >= 3.13.0)
- An [Appwrite Cloud](https://cloud.appwrite.io) account (or self-hosted instance)
- Android Studio / Xcode for mobile builds

---

## Setup

### 1. Clone the repository

```bash
git clone <repo-url>
cd pulse-chat-Appwrite
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Configure environment

Copy the example env file and fill in your Appwrite credentials:

```bash
cp .env.example .env
```

Edit `.env` with your values:

```bash
APPWRITE_ENDPOINT=https://cloud.appwrite.io/v1
APPWRITE_PROJECT_ID=your_project_id
APPWRITE_API_KEY=your_api_key
```

### 4. Set up Appwrite backend

Create the following in your Appwrite console:

1. **Project** named "Pulse"
2. **Platforms** - Android (`com.anik.pulsechat`) and iOS (`com.anik.pulsechat`)
3. **Database** with ID `pulse` and these tables:
   - `users` - User profiles
   - `conversations` - Chat conversations
   - `conversation_members` - Membership tracking
   - `messages` - Chat messages
   - `typing_status` - Typing indicators
   - `delivery_state` - Message delivery tracking
   - `circles` - Presence circles
   - `circle_members` - Circle membership
4. **Storage bucket** with ID `chat_media` (15MB max, allowed: jpg, jpeg, png, gif, webp, pdf, mp4, mov)
5. **API key** with scopes: `databases.read`, `databases.write`, `users.read`, `users.write`, `functions.execute`, `files.read`, `files.write`

### 5. Run code generation

```bash
dart run build_runner build --delete-conflicting-outputs
```

### 6. Run the app

```bash
flutter run
```

Or with explicit dart-defines:

```bash
flutter run \
  --dart-define=APPWRITE_ENDPOINT=https://cloud.appwrite.io/v1 \
  --dart-define=APPWRITE_PROJECT_ID=your_project_id
```

---

## Build

```bash
flutter build apk       # Android
flutter build ios       # iOS
flutter build web       # Web
flutter build linux     # Linux
```

---

## Cloud Functions (Optional)

Deploy these for full functionality:

| Function | Trigger | Purpose |
|---|---|---|
| `update_sequence` | SDK invoke | Atomic sequence number assignment for messages |
| `transition_delivery` | SDK invoke | Mark messages as delivered/read |
| `cleanup_typing` | CRON (every 30s) | Delete expired typing status rows |
| `notify_new_message` | Database event | Send push notifications to conversation members |

---

## License

This project is private and proprietary.
