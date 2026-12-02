// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'free_summary_quota.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FreeSummaryQuota {

@IntOrStringConverter() int get dailyLimit;@IntOrStringConverter() int get used;/// Summaries generating right now; each one holds a slot until it ends.
@IntOrStringConverter() int get reserved;/// Daily slots that can be started now, as the server counts them.
@NullableIntOrStringConverter() int? get remaining; DateTime? get resetsAt; RegenerationQuota? get regeneration;
/// Create a copy of FreeSummaryQuota
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FreeSummaryQuotaCopyWith<FreeSummaryQuota> get copyWith => _$FreeSummaryQuotaCopyWithImpl<FreeSummaryQuota>(this as FreeSummaryQuota, _$identity);

  /// Serializes this FreeSummaryQuota to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FreeSummaryQuota&&(identical(other.dailyLimit, dailyLimit) || other.dailyLimit == dailyLimit)&&(identical(other.used, used) || other.used == used)&&(identical(other.reserved, reserved) || other.reserved == reserved)&&(identical(other.remaining, remaining) || other.remaining == remaining)&&(identical(other.resetsAt, resetsAt) || other.resetsAt == resetsAt)&&(identical(other.regeneration, regeneration) || other.regeneration == regeneration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dailyLimit,used,reserved,remaining,resetsAt,regeneration);

@override
String toString() {
  return 'FreeSummaryQuota(dailyLimit: $dailyLimit, used: $used, reserved: $reserved, remaining: $remaining, resetsAt: $resetsAt, regeneration: $regeneration)';
}


}

/// @nodoc
abstract mixin class $FreeSummaryQuotaCopyWith<$Res>  {
  factory $FreeSummaryQuotaCopyWith(FreeSummaryQuota value, $Res Function(FreeSummaryQuota) _then) = _$FreeSummaryQuotaCopyWithImpl;
@useResult
$Res call({
@IntOrStringConverter() int dailyLimit,@IntOrStringConverter() int used,@IntOrStringConverter() int reserved,@NullableIntOrStringConverter() int? remaining, DateTime? resetsAt, RegenerationQuota? regeneration
});


$RegenerationQuotaCopyWith<$Res>? get regeneration;

}
/// @nodoc
class _$FreeSummaryQuotaCopyWithImpl<$Res>
    implements $FreeSummaryQuotaCopyWith<$Res> {
  _$FreeSummaryQuotaCopyWithImpl(this._self, this._then);

  final FreeSummaryQuota _self;
  final $Res Function(FreeSummaryQuota) _then;

/// Create a copy of FreeSummaryQuota
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dailyLimit = null,Object? used = null,Object? reserved = null,Object? remaining = freezed,Object? resetsAt = freezed,Object? regeneration = freezed,}) {
  return _then(_self.copyWith(
dailyLimit: null == dailyLimit ? _self.dailyLimit : dailyLimit // ignore: cast_nullable_to_non_nullable
as int,used: null == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as int,reserved: null == reserved ? _self.reserved : reserved // ignore: cast_nullable_to_non_nullable
as int,remaining: freezed == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
as int?,resetsAt: freezed == resetsAt ? _self.resetsAt : resetsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,regeneration: freezed == regeneration ? _self.regeneration : regeneration // ignore: cast_nullable_to_non_nullable
as RegenerationQuota?,
  ));
}
/// Create a copy of FreeSummaryQuota
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RegenerationQuotaCopyWith<$Res>? get regeneration {
    if (_self.regeneration == null) {
    return null;
  }

  return $RegenerationQuotaCopyWith<$Res>(_self.regeneration!, (value) {
    return _then(_self.copyWith(regeneration: value));
  });
}
}


/// Adds pattern-matching-related methods to [FreeSummaryQuota].
extension FreeSummaryQuotaPatterns on FreeSummaryQuota {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FreeSummaryQuota value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FreeSummaryQuota() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FreeSummaryQuota value)  $default,){
final _that = this;
switch (_that) {
case _FreeSummaryQuota():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FreeSummaryQuota value)?  $default,){
final _that = this;
switch (_that) {
case _FreeSummaryQuota() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntOrStringConverter()  int dailyLimit, @IntOrStringConverter()  int used, @IntOrStringConverter()  int reserved, @NullableIntOrStringConverter()  int? remaining,  DateTime? resetsAt,  RegenerationQuota? regeneration)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FreeSummaryQuota() when $default != null:
return $default(_that.dailyLimit,_that.used,_that.reserved,_that.remaining,_that.resetsAt,_that.regeneration);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntOrStringConverter()  int dailyLimit, @IntOrStringConverter()  int used, @IntOrStringConverter()  int reserved, @NullableIntOrStringConverter()  int? remaining,  DateTime? resetsAt,  RegenerationQuota? regeneration)  $default,) {final _that = this;
switch (_that) {
case _FreeSummaryQuota():
return $default(_that.dailyLimit,_that.used,_that.reserved,_that.remaining,_that.resetsAt,_that.regeneration);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntOrStringConverter()  int dailyLimit, @IntOrStringConverter()  int used, @IntOrStringConverter()  int reserved, @NullableIntOrStringConverter()  int? remaining,  DateTime? resetsAt,  RegenerationQuota? regeneration)?  $default,) {final _that = this;
switch (_that) {
case _FreeSummaryQuota() when $default != null:
return $default(_that.dailyLimit,_that.used,_that.reserved,_that.remaining,_that.resetsAt,_that.regeneration);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FreeSummaryQuota extends FreeSummaryQuota {
  const _FreeSummaryQuota({@IntOrStringConverter() this.dailyLimit = 0, @IntOrStringConverter() this.used = 0, @IntOrStringConverter() this.reserved = 0, @NullableIntOrStringConverter() this.remaining, this.resetsAt, this.regeneration}): super._();
  factory _FreeSummaryQuota.fromJson(Map<String, dynamic> json) => _$FreeSummaryQuotaFromJson(json);

@override@JsonKey()@IntOrStringConverter() final  int dailyLimit;
@override@JsonKey()@IntOrStringConverter() final  int used;
/// Summaries generating right now; each one holds a slot until it ends.
@override@JsonKey()@IntOrStringConverter() final  int reserved;
/// Daily slots that can be started now, as the server counts them.
@override@NullableIntOrStringConverter() final  int? remaining;
@override final  DateTime? resetsAt;
@override final  RegenerationQuota? regeneration;

/// Create a copy of FreeSummaryQuota
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FreeSummaryQuotaCopyWith<_FreeSummaryQuota> get copyWith => __$FreeSummaryQuotaCopyWithImpl<_FreeSummaryQuota>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FreeSummaryQuotaToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FreeSummaryQuota&&(identical(other.dailyLimit, dailyLimit) || other.dailyLimit == dailyLimit)&&(identical(other.used, used) || other.used == used)&&(identical(other.reserved, reserved) || other.reserved == reserved)&&(identical(other.remaining, remaining) || other.remaining == remaining)&&(identical(other.resetsAt, resetsAt) || other.resetsAt == resetsAt)&&(identical(other.regeneration, regeneration) || other.regeneration == regeneration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dailyLimit,used,reserved,remaining,resetsAt,regeneration);

@override
String toString() {
  return 'FreeSummaryQuota(dailyLimit: $dailyLimit, used: $used, reserved: $reserved, remaining: $remaining, resetsAt: $resetsAt, regeneration: $regeneration)';
}


}

/// @nodoc
abstract mixin class _$FreeSummaryQuotaCopyWith<$Res> implements $FreeSummaryQuotaCopyWith<$Res> {
  factory _$FreeSummaryQuotaCopyWith(_FreeSummaryQuota value, $Res Function(_FreeSummaryQuota) _then) = __$FreeSummaryQuotaCopyWithImpl;
@override @useResult
$Res call({
@IntOrStringConverter() int dailyLimit,@IntOrStringConverter() int used,@IntOrStringConverter() int reserved,@NullableIntOrStringConverter() int? remaining, DateTime? resetsAt, RegenerationQuota? regeneration
});


@override $RegenerationQuotaCopyWith<$Res>? get regeneration;

}
/// @nodoc
class __$FreeSummaryQuotaCopyWithImpl<$Res>
    implements _$FreeSummaryQuotaCopyWith<$Res> {
  __$FreeSummaryQuotaCopyWithImpl(this._self, this._then);

  final _FreeSummaryQuota _self;
  final $Res Function(_FreeSummaryQuota) _then;

/// Create a copy of FreeSummaryQuota
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dailyLimit = null,Object? used = null,Object? reserved = null,Object? remaining = freezed,Object? resetsAt = freezed,Object? regeneration = freezed,}) {
  return _then(_FreeSummaryQuota(
dailyLimit: null == dailyLimit ? _self.dailyLimit : dailyLimit // ignore: cast_nullable_to_non_nullable
as int,used: null == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as int,reserved: null == reserved ? _self.reserved : reserved // ignore: cast_nullable_to_non_nullable
as int,remaining: freezed == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
as int?,resetsAt: freezed == resetsAt ? _self.resetsAt : resetsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,regeneration: freezed == regeneration ? _self.regeneration : regeneration // ignore: cast_nullable_to_non_nullable
as RegenerationQuota?,
  ));
}

/// Create a copy of FreeSummaryQuota
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RegenerationQuotaCopyWith<$Res>? get regeneration {
    if (_self.regeneration == null) {
    return null;
  }

  return $RegenerationQuotaCopyWith<$Res>(_self.regeneration!, (value) {
    return _then(_self.copyWith(regeneration: value));
  });
}
}


/// @nodoc
mixin _$RegenerationQuota {

@IntOrStringConverter() int get limit;@IntOrStringConverter() int get used;@IntOrStringConverter() int get reserved;@IntOrStringConverter() int get remaining;/// Whether this search already has a summary from this tool.
 bool get hasOriginal;/// Which allowance the next generation uses: `regeneration` or `daily`.
 String get nextAllowance; bool get canGenerate;
/// Create a copy of RegenerationQuota
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegenerationQuotaCopyWith<RegenerationQuota> get copyWith => _$RegenerationQuotaCopyWithImpl<RegenerationQuota>(this as RegenerationQuota, _$identity);

  /// Serializes this RegenerationQuota to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegenerationQuota&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.used, used) || other.used == used)&&(identical(other.reserved, reserved) || other.reserved == reserved)&&(identical(other.remaining, remaining) || other.remaining == remaining)&&(identical(other.hasOriginal, hasOriginal) || other.hasOriginal == hasOriginal)&&(identical(other.nextAllowance, nextAllowance) || other.nextAllowance == nextAllowance)&&(identical(other.canGenerate, canGenerate) || other.canGenerate == canGenerate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,limit,used,reserved,remaining,hasOriginal,nextAllowance,canGenerate);

@override
String toString() {
  return 'RegenerationQuota(limit: $limit, used: $used, reserved: $reserved, remaining: $remaining, hasOriginal: $hasOriginal, nextAllowance: $nextAllowance, canGenerate: $canGenerate)';
}


}

/// @nodoc
abstract mixin class $RegenerationQuotaCopyWith<$Res>  {
  factory $RegenerationQuotaCopyWith(RegenerationQuota value, $Res Function(RegenerationQuota) _then) = _$RegenerationQuotaCopyWithImpl;
@useResult
$Res call({
@IntOrStringConverter() int limit,@IntOrStringConverter() int used,@IntOrStringConverter() int reserved,@IntOrStringConverter() int remaining, bool hasOriginal, String nextAllowance, bool canGenerate
});




}
/// @nodoc
class _$RegenerationQuotaCopyWithImpl<$Res>
    implements $RegenerationQuotaCopyWith<$Res> {
  _$RegenerationQuotaCopyWithImpl(this._self, this._then);

  final RegenerationQuota _self;
  final $Res Function(RegenerationQuota) _then;

/// Create a copy of RegenerationQuota
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? limit = null,Object? used = null,Object? reserved = null,Object? remaining = null,Object? hasOriginal = null,Object? nextAllowance = null,Object? canGenerate = null,}) {
  return _then(_self.copyWith(
limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,used: null == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as int,reserved: null == reserved ? _self.reserved : reserved // ignore: cast_nullable_to_non_nullable
as int,remaining: null == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
as int,hasOriginal: null == hasOriginal ? _self.hasOriginal : hasOriginal // ignore: cast_nullable_to_non_nullable
as bool,nextAllowance: null == nextAllowance ? _self.nextAllowance : nextAllowance // ignore: cast_nullable_to_non_nullable
as String,canGenerate: null == canGenerate ? _self.canGenerate : canGenerate // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [RegenerationQuota].
extension RegenerationQuotaPatterns on RegenerationQuota {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RegenerationQuota value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RegenerationQuota() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RegenerationQuota value)  $default,){
final _that = this;
switch (_that) {
case _RegenerationQuota():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RegenerationQuota value)?  $default,){
final _that = this;
switch (_that) {
case _RegenerationQuota() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntOrStringConverter()  int limit, @IntOrStringConverter()  int used, @IntOrStringConverter()  int reserved, @IntOrStringConverter()  int remaining,  bool hasOriginal,  String nextAllowance,  bool canGenerate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RegenerationQuota() when $default != null:
return $default(_that.limit,_that.used,_that.reserved,_that.remaining,_that.hasOriginal,_that.nextAllowance,_that.canGenerate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntOrStringConverter()  int limit, @IntOrStringConverter()  int used, @IntOrStringConverter()  int reserved, @IntOrStringConverter()  int remaining,  bool hasOriginal,  String nextAllowance,  bool canGenerate)  $default,) {final _that = this;
switch (_that) {
case _RegenerationQuota():
return $default(_that.limit,_that.used,_that.reserved,_that.remaining,_that.hasOriginal,_that.nextAllowance,_that.canGenerate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntOrStringConverter()  int limit, @IntOrStringConverter()  int used, @IntOrStringConverter()  int reserved, @IntOrStringConverter()  int remaining,  bool hasOriginal,  String nextAllowance,  bool canGenerate)?  $default,) {final _that = this;
switch (_that) {
case _RegenerationQuota() when $default != null:
return $default(_that.limit,_that.used,_that.reserved,_that.remaining,_that.hasOriginal,_that.nextAllowance,_that.canGenerate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RegenerationQuota extends RegenerationQuota {
  const _RegenerationQuota({@IntOrStringConverter() this.limit = 0, @IntOrStringConverter() this.used = 0, @IntOrStringConverter() this.reserved = 0, @IntOrStringConverter() this.remaining = 0, this.hasOriginal = false, this.nextAllowance = '', this.canGenerate = false}): super._();
  factory _RegenerationQuota.fromJson(Map<String, dynamic> json) => _$RegenerationQuotaFromJson(json);

@override@JsonKey()@IntOrStringConverter() final  int limit;
@override@JsonKey()@IntOrStringConverter() final  int used;
@override@JsonKey()@IntOrStringConverter() final  int reserved;
@override@JsonKey()@IntOrStringConverter() final  int remaining;
/// Whether this search already has a summary from this tool.
@override@JsonKey() final  bool hasOriginal;
/// Which allowance the next generation uses: `regeneration` or `daily`.
@override@JsonKey() final  String nextAllowance;
@override@JsonKey() final  bool canGenerate;

/// Create a copy of RegenerationQuota
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegenerationQuotaCopyWith<_RegenerationQuota> get copyWith => __$RegenerationQuotaCopyWithImpl<_RegenerationQuota>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RegenerationQuotaToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegenerationQuota&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.used, used) || other.used == used)&&(identical(other.reserved, reserved) || other.reserved == reserved)&&(identical(other.remaining, remaining) || other.remaining == remaining)&&(identical(other.hasOriginal, hasOriginal) || other.hasOriginal == hasOriginal)&&(identical(other.nextAllowance, nextAllowance) || other.nextAllowance == nextAllowance)&&(identical(other.canGenerate, canGenerate) || other.canGenerate == canGenerate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,limit,used,reserved,remaining,hasOriginal,nextAllowance,canGenerate);

@override
String toString() {
  return 'RegenerationQuota(limit: $limit, used: $used, reserved: $reserved, remaining: $remaining, hasOriginal: $hasOriginal, nextAllowance: $nextAllowance, canGenerate: $canGenerate)';
}


}

/// @nodoc
abstract mixin class _$RegenerationQuotaCopyWith<$Res> implements $RegenerationQuotaCopyWith<$Res> {
  factory _$RegenerationQuotaCopyWith(_RegenerationQuota value, $Res Function(_RegenerationQuota) _then) = __$RegenerationQuotaCopyWithImpl;
@override @useResult
$Res call({
@IntOrStringConverter() int limit,@IntOrStringConverter() int used,@IntOrStringConverter() int reserved,@IntOrStringConverter() int remaining, bool hasOriginal, String nextAllowance, bool canGenerate
});




}
/// @nodoc
class __$RegenerationQuotaCopyWithImpl<$Res>
    implements _$RegenerationQuotaCopyWith<$Res> {
  __$RegenerationQuotaCopyWithImpl(this._self, this._then);

  final _RegenerationQuota _self;
  final $Res Function(_RegenerationQuota) _then;

/// Create a copy of RegenerationQuota
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? limit = null,Object? used = null,Object? reserved = null,Object? remaining = null,Object? hasOriginal = null,Object? nextAllowance = null,Object? canGenerate = null,}) {
  return _then(_RegenerationQuota(
limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,used: null == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as int,reserved: null == reserved ? _self.reserved : reserved // ignore: cast_nullable_to_non_nullable
as int,remaining: null == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
as int,hasOriginal: null == hasOriginal ? _self.hasOriginal : hasOriginal // ignore: cast_nullable_to_non_nullable
as bool,nextAllowance: null == nextAllowance ? _self.nextAllowance : nextAllowance // ignore: cast_nullable_to_non_nullable
as String,canGenerate: null == canGenerate ? _self.canGenerate : canGenerate // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
