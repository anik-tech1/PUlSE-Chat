// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppUser {

@JsonKey(name: '\$id') String get id;@JsonKey(name: 'username') String get username;@JsonKey(name: 'display_name') String get displayName;@JsonKey(name: 'avatar_url') String? get avatarUrl;@JsonKey(name: 'bio') String get bio;@JsonKey(name: 'status') String get status;@JsonKey(name: 'last_active_at') DateTime? get lastActiveAt;@JsonKey(name: 'status_message') String? get statusMessage;@JsonKey(name: 'read_receipts_enabled') bool get readReceiptsEnabled;@JsonKey(name: 'typing_indicators_enabled') bool get typingIndicatorsEnabled;@JsonKey(name: 'fcm_token') String? get fcmToken;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;
/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppUserCopyWith<AppUser> get copyWith => _$AppUserCopyWithImpl<AppUser>(this as AppUser, _$identity);

  /// Serializes this AppUser to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppUser&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.status, status) || other.status == status)&&(identical(other.lastActiveAt, lastActiveAt) || other.lastActiveAt == lastActiveAt)&&(identical(other.statusMessage, statusMessage) || other.statusMessage == statusMessage)&&(identical(other.readReceiptsEnabled, readReceiptsEnabled) || other.readReceiptsEnabled == readReceiptsEnabled)&&(identical(other.typingIndicatorsEnabled, typingIndicatorsEnabled) || other.typingIndicatorsEnabled == typingIndicatorsEnabled)&&(identical(other.fcmToken, fcmToken) || other.fcmToken == fcmToken)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username,displayName,avatarUrl,bio,status,lastActiveAt,statusMessage,readReceiptsEnabled,typingIndicatorsEnabled,fcmToken,createdAt,updatedAt);

@override
String toString() {
  return 'AppUser(id: $id, username: $username, displayName: $displayName, avatarUrl: $avatarUrl, bio: $bio, status: $status, lastActiveAt: $lastActiveAt, statusMessage: $statusMessage, readReceiptsEnabled: $readReceiptsEnabled, typingIndicatorsEnabled: $typingIndicatorsEnabled, fcmToken: $fcmToken, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $AppUserCopyWith<$Res>  {
  factory $AppUserCopyWith(AppUser value, $Res Function(AppUser) _then) = _$AppUserCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '\$id') String id,@JsonKey(name: 'username') String username,@JsonKey(name: 'display_name') String displayName,@JsonKey(name: 'avatar_url') String? avatarUrl,@JsonKey(name: 'bio') String bio,@JsonKey(name: 'status') String status,@JsonKey(name: 'last_active_at') DateTime? lastActiveAt,@JsonKey(name: 'status_message') String? statusMessage,@JsonKey(name: 'read_receipts_enabled') bool readReceiptsEnabled,@JsonKey(name: 'typing_indicators_enabled') bool typingIndicatorsEnabled,@JsonKey(name: 'fcm_token') String? fcmToken,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt
});




}
/// @nodoc
class _$AppUserCopyWithImpl<$Res>
    implements $AppUserCopyWith<$Res> {
  _$AppUserCopyWithImpl(this._self, this._then);

  final AppUser _self;
  final $Res Function(AppUser) _then;

/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? username = null,Object? displayName = null,Object? avatarUrl = freezed,Object? bio = null,Object? status = null,Object? lastActiveAt = freezed,Object? statusMessage = freezed,Object? readReceiptsEnabled = null,Object? typingIndicatorsEnabled = null,Object? fcmToken = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(AppUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,bio: null == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,lastActiveAt: freezed == lastActiveAt ? _self.lastActiveAt : lastActiveAt // ignore: cast_nullable_to_non_nullable
as DateTime?,statusMessage: freezed == statusMessage ? _self.statusMessage : statusMessage // ignore: cast_nullable_to_non_nullable
as String?,readReceiptsEnabled: null == readReceiptsEnabled ? _self.readReceiptsEnabled : readReceiptsEnabled // ignore: cast_nullable_to_non_nullable
as bool,typingIndicatorsEnabled: null == typingIndicatorsEnabled ? _self.typingIndicatorsEnabled : typingIndicatorsEnabled // ignore: cast_nullable_to_non_nullable
as bool,fcmToken: freezed == fcmToken ? _self.fcmToken : fcmToken // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [AppUser].
extension AppUserPatterns on AppUser {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppUser() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppUser value)  $default,){
final _that = this;
switch (_that) {
case _AppUser():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppUser value)?  $default,){
final _that = this;
switch (_that) {
case _AppUser() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '\$id')  String id, @JsonKey(name: 'username')  String username, @JsonKey(name: 'display_name')  String displayName, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'bio')  String bio, @JsonKey(name: 'status')  String status, @JsonKey(name: 'last_active_at')  DateTime? lastActiveAt, @JsonKey(name: 'status_message')  String? statusMessage, @JsonKey(name: 'read_receipts_enabled')  bool readReceiptsEnabled, @JsonKey(name: 'typing_indicators_enabled')  bool typingIndicatorsEnabled, @JsonKey(name: 'fcm_token')  String? fcmToken, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppUser() when $default != null:
return $default(_that.id,_that.username,_that.displayName,_that.avatarUrl,_that.bio,_that.status,_that.lastActiveAt,_that.statusMessage,_that.readReceiptsEnabled,_that.typingIndicatorsEnabled,_that.fcmToken,_that.createdAt,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '\$id')  String id, @JsonKey(name: 'username')  String username, @JsonKey(name: 'display_name')  String displayName, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'bio')  String bio, @JsonKey(name: 'status')  String status, @JsonKey(name: 'last_active_at')  DateTime? lastActiveAt, @JsonKey(name: 'status_message')  String? statusMessage, @JsonKey(name: 'read_receipts_enabled')  bool readReceiptsEnabled, @JsonKey(name: 'typing_indicators_enabled')  bool typingIndicatorsEnabled, @JsonKey(name: 'fcm_token')  String? fcmToken, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _AppUser():
return $default(_that.id,_that.username,_that.displayName,_that.avatarUrl,_that.bio,_that.status,_that.lastActiveAt,_that.statusMessage,_that.readReceiptsEnabled,_that.typingIndicatorsEnabled,_that.fcmToken,_that.createdAt,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '\$id')  String id, @JsonKey(name: 'username')  String username, @JsonKey(name: 'display_name')  String displayName, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'bio')  String bio, @JsonKey(name: 'status')  String status, @JsonKey(name: 'last_active_at')  DateTime? lastActiveAt, @JsonKey(name: 'status_message')  String? statusMessage, @JsonKey(name: 'read_receipts_enabled')  bool readReceiptsEnabled, @JsonKey(name: 'typing_indicators_enabled')  bool typingIndicatorsEnabled, @JsonKey(name: 'fcm_token')  String? fcmToken, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _AppUser() when $default != null:
return $default(_that.id,_that.username,_that.displayName,_that.avatarUrl,_that.bio,_that.status,_that.lastActiveAt,_that.statusMessage,_that.readReceiptsEnabled,_that.typingIndicatorsEnabled,_that.fcmToken,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppUser implements AppUser {
  const _AppUser({@JsonKey(name: '\$id') required this.id, @JsonKey(name: 'username') required this.username, @JsonKey(name: 'display_name') required this.displayName, @JsonKey(name: 'avatar_url') this.avatarUrl, @JsonKey(name: 'bio') this.bio = '', @JsonKey(name: 'status') this.status = 'offline', @JsonKey(name: 'last_active_at') this.lastActiveAt, @JsonKey(name: 'status_message') this.statusMessage, @JsonKey(name: 'read_receipts_enabled') this.readReceiptsEnabled = true, @JsonKey(name: 'typing_indicators_enabled') this.typingIndicatorsEnabled = true, @JsonKey(name: 'fcm_token') this.fcmToken, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt});
  factory _AppUser.fromJson(Map<String, dynamic> json) => _$AppUserFromJson(json);

@override@JsonKey(name: '\$id') final  String id;
@override@JsonKey(name: 'username') final  String username;
@override@JsonKey(name: 'display_name') final  String displayName;
@override@JsonKey(name: 'avatar_url') final  String? avatarUrl;
@override@JsonKey(name: 'bio') final  String bio;
@override@JsonKey(name: 'status') final  String status;
@override@JsonKey(name: 'last_active_at') final  DateTime? lastActiveAt;
@override@JsonKey(name: 'status_message') final  String? statusMessage;
@override@JsonKey(name: 'read_receipts_enabled') final  bool readReceiptsEnabled;
@override@JsonKey(name: 'typing_indicators_enabled') final  bool typingIndicatorsEnabled;
@override@JsonKey(name: 'fcm_token') final  String? fcmToken;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;

/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppUserCopyWith<_AppUser> get copyWith => __$AppUserCopyWithImpl<_AppUser>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppUserToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppUser&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.status, status) || other.status == status)&&(identical(other.lastActiveAt, lastActiveAt) || other.lastActiveAt == lastActiveAt)&&(identical(other.statusMessage, statusMessage) || other.statusMessage == statusMessage)&&(identical(other.readReceiptsEnabled, readReceiptsEnabled) || other.readReceiptsEnabled == readReceiptsEnabled)&&(identical(other.typingIndicatorsEnabled, typingIndicatorsEnabled) || other.typingIndicatorsEnabled == typingIndicatorsEnabled)&&(identical(other.fcmToken, fcmToken) || other.fcmToken == fcmToken)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username,displayName,avatarUrl,bio,status,lastActiveAt,statusMessage,readReceiptsEnabled,typingIndicatorsEnabled,fcmToken,createdAt,updatedAt);

@override
String toString() {
  return 'AppUser(id: $id, username: $username, displayName: $displayName, avatarUrl: $avatarUrl, bio: $bio, status: $status, lastActiveAt: $lastActiveAt, statusMessage: $statusMessage, readReceiptsEnabled: $readReceiptsEnabled, typingIndicatorsEnabled: $typingIndicatorsEnabled, fcmToken: $fcmToken, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$AppUserCopyWith<$Res> implements $AppUserCopyWith<$Res> {
  factory _$AppUserCopyWith(_AppUser value, $Res Function(_AppUser) _then) = __$AppUserCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '\$id') String id,@JsonKey(name: 'username') String username,@JsonKey(name: 'display_name') String displayName,@JsonKey(name: 'avatar_url') String? avatarUrl,@JsonKey(name: 'bio') String bio,@JsonKey(name: 'status') String status,@JsonKey(name: 'last_active_at') DateTime? lastActiveAt,@JsonKey(name: 'status_message') String? statusMessage,@JsonKey(name: 'read_receipts_enabled') bool readReceiptsEnabled,@JsonKey(name: 'typing_indicators_enabled') bool typingIndicatorsEnabled,@JsonKey(name: 'fcm_token') String? fcmToken,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt
});




}
/// @nodoc
class __$AppUserCopyWithImpl<$Res>
    implements _$AppUserCopyWith<$Res> {
  __$AppUserCopyWithImpl(this._self, this._then);

  final _AppUser _self;
  final $Res Function(_AppUser) _then;

/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? username = null,Object? displayName = null,Object? avatarUrl = freezed,Object? bio = null,Object? status = null,Object? lastActiveAt = freezed,Object? statusMessage = freezed,Object? readReceiptsEnabled = null,Object? typingIndicatorsEnabled = null,Object? fcmToken = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_AppUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,bio: null == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,lastActiveAt: freezed == lastActiveAt ? _self.lastActiveAt : lastActiveAt // ignore: cast_nullable_to_non_nullable
as DateTime?,statusMessage: freezed == statusMessage ? _self.statusMessage : statusMessage // ignore: cast_nullable_to_non_nullable
as String?,readReceiptsEnabled: null == readReceiptsEnabled ? _self.readReceiptsEnabled : readReceiptsEnabled // ignore: cast_nullable_to_non_nullable
as bool,typingIndicatorsEnabled: null == typingIndicatorsEnabled ? _self.typingIndicatorsEnabled : typingIndicatorsEnabled // ignore: cast_nullable_to_non_nullable
as bool,fcmToken: freezed == fcmToken ? _self.fcmToken : fcmToken // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
