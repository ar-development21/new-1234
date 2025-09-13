// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'topic_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Topic {

 String get topic;@JsonKey(name: 'description_seo') String? get descriptionSeo;@JsonKey(name: 'topic_name_id') String get topicNameId;
/// Create a copy of Topic
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TopicCopyWith<Topic> get copyWith => _$TopicCopyWithImpl<Topic>(this as Topic, _$identity);

  /// Serializes this Topic to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Topic&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.descriptionSeo, descriptionSeo) || other.descriptionSeo == descriptionSeo)&&(identical(other.topicNameId, topicNameId) || other.topicNameId == topicNameId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,topic,descriptionSeo,topicNameId);

@override
String toString() {
  return 'Topic(topic: $topic, descriptionSeo: $descriptionSeo, topicNameId: $topicNameId)';
}


}

/// @nodoc
abstract mixin class $TopicCopyWith<$Res>  {
  factory $TopicCopyWith(Topic value, $Res Function(Topic) _then) = _$TopicCopyWithImpl;
@useResult
$Res call({
 String topic,@JsonKey(name: 'description_seo') String? descriptionSeo,@JsonKey(name: 'topic_name_id') String topicNameId
});




}
/// @nodoc
class _$TopicCopyWithImpl<$Res>
    implements $TopicCopyWith<$Res> {
  _$TopicCopyWithImpl(this._self, this._then);

  final Topic _self;
  final $Res Function(Topic) _then;

/// Create a copy of Topic
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? topic = null,Object? descriptionSeo = freezed,Object? topicNameId = null,}) {
  return _then(_self.copyWith(
topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,descriptionSeo: freezed == descriptionSeo ? _self.descriptionSeo : descriptionSeo // ignore: cast_nullable_to_non_nullable
as String?,topicNameId: null == topicNameId ? _self.topicNameId : topicNameId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Topic].
extension TopicPatterns on Topic {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Topic value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Topic() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Topic value)  $default,){
final _that = this;
switch (_that) {
case _Topic():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Topic value)?  $default,){
final _that = this;
switch (_that) {
case _Topic() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String topic, @JsonKey(name: 'description_seo')  String? descriptionSeo, @JsonKey(name: 'topic_name_id')  String topicNameId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Topic() when $default != null:
return $default(_that.topic,_that.descriptionSeo,_that.topicNameId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String topic, @JsonKey(name: 'description_seo')  String? descriptionSeo, @JsonKey(name: 'topic_name_id')  String topicNameId)  $default,) {final _that = this;
switch (_that) {
case _Topic():
return $default(_that.topic,_that.descriptionSeo,_that.topicNameId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String topic, @JsonKey(name: 'description_seo')  String? descriptionSeo, @JsonKey(name: 'topic_name_id')  String topicNameId)?  $default,) {final _that = this;
switch (_that) {
case _Topic() when $default != null:
return $default(_that.topic,_that.descriptionSeo,_that.topicNameId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Topic implements Topic {
  const _Topic({required this.topic, @JsonKey(name: 'description_seo') this.descriptionSeo, @JsonKey(name: 'topic_name_id') required this.topicNameId});
  factory _Topic.fromJson(Map<String, dynamic> json) => _$TopicFromJson(json);

@override final  String topic;
@override@JsonKey(name: 'description_seo') final  String? descriptionSeo;
@override@JsonKey(name: 'topic_name_id') final  String topicNameId;

/// Create a copy of Topic
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TopicCopyWith<_Topic> get copyWith => __$TopicCopyWithImpl<_Topic>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TopicToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Topic&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.descriptionSeo, descriptionSeo) || other.descriptionSeo == descriptionSeo)&&(identical(other.topicNameId, topicNameId) || other.topicNameId == topicNameId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,topic,descriptionSeo,topicNameId);

@override
String toString() {
  return 'Topic(topic: $topic, descriptionSeo: $descriptionSeo, topicNameId: $topicNameId)';
}


}

/// @nodoc
abstract mixin class _$TopicCopyWith<$Res> implements $TopicCopyWith<$Res> {
  factory _$TopicCopyWith(_Topic value, $Res Function(_Topic) _then) = __$TopicCopyWithImpl;
@override @useResult
$Res call({
 String topic,@JsonKey(name: 'description_seo') String? descriptionSeo,@JsonKey(name: 'topic_name_id') String topicNameId
});




}
/// @nodoc
class __$TopicCopyWithImpl<$Res>
    implements _$TopicCopyWith<$Res> {
  __$TopicCopyWithImpl(this._self, this._then);

  final _Topic _self;
  final $Res Function(_Topic) _then;

/// Create a copy of Topic
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? topic = null,Object? descriptionSeo = freezed,Object? topicNameId = null,}) {
  return _then(_Topic(
topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,descriptionSeo: freezed == descriptionSeo ? _self.descriptionSeo : descriptionSeo // ignore: cast_nullable_to_non_nullable
as String?,topicNameId: null == topicNameId ? _self.topicNameId : topicNameId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$TopicDetails {

@JsonKey(name: 'current_topic') TopicInfo get currentTopic;@JsonKey(name: 'previous_topics') List<TopicInfo> get previousTopics;@JsonKey(name: 'next_topics') List<TopicInfo> get nextTopics;
/// Create a copy of TopicDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TopicDetailsCopyWith<TopicDetails> get copyWith => _$TopicDetailsCopyWithImpl<TopicDetails>(this as TopicDetails, _$identity);

  /// Serializes this TopicDetails to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TopicDetails&&(identical(other.currentTopic, currentTopic) || other.currentTopic == currentTopic)&&const DeepCollectionEquality().equals(other.previousTopics, previousTopics)&&const DeepCollectionEquality().equals(other.nextTopics, nextTopics));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,currentTopic,const DeepCollectionEquality().hash(previousTopics),const DeepCollectionEquality().hash(nextTopics));

@override
String toString() {
  return 'TopicDetails(currentTopic: $currentTopic, previousTopics: $previousTopics, nextTopics: $nextTopics)';
}


}

/// @nodoc
abstract mixin class $TopicDetailsCopyWith<$Res>  {
  factory $TopicDetailsCopyWith(TopicDetails value, $Res Function(TopicDetails) _then) = _$TopicDetailsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'current_topic') TopicInfo currentTopic,@JsonKey(name: 'previous_topics') List<TopicInfo> previousTopics,@JsonKey(name: 'next_topics') List<TopicInfo> nextTopics
});


$TopicInfoCopyWith<$Res> get currentTopic;

}
/// @nodoc
class _$TopicDetailsCopyWithImpl<$Res>
    implements $TopicDetailsCopyWith<$Res> {
  _$TopicDetailsCopyWithImpl(this._self, this._then);

  final TopicDetails _self;
  final $Res Function(TopicDetails) _then;

/// Create a copy of TopicDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentTopic = null,Object? previousTopics = null,Object? nextTopics = null,}) {
  return _then(_self.copyWith(
currentTopic: null == currentTopic ? _self.currentTopic : currentTopic // ignore: cast_nullable_to_non_nullable
as TopicInfo,previousTopics: null == previousTopics ? _self.previousTopics : previousTopics // ignore: cast_nullable_to_non_nullable
as List<TopicInfo>,nextTopics: null == nextTopics ? _self.nextTopics : nextTopics // ignore: cast_nullable_to_non_nullable
as List<TopicInfo>,
  ));
}
/// Create a copy of TopicDetails
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TopicInfoCopyWith<$Res> get currentTopic {
  
  return $TopicInfoCopyWith<$Res>(_self.currentTopic, (value) {
    return _then(_self.copyWith(currentTopic: value));
  });
}
}


/// Adds pattern-matching-related methods to [TopicDetails].
extension TopicDetailsPatterns on TopicDetails {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TopicDetails value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TopicDetails() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TopicDetails value)  $default,){
final _that = this;
switch (_that) {
case _TopicDetails():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TopicDetails value)?  $default,){
final _that = this;
switch (_that) {
case _TopicDetails() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'current_topic')  TopicInfo currentTopic, @JsonKey(name: 'previous_topics')  List<TopicInfo> previousTopics, @JsonKey(name: 'next_topics')  List<TopicInfo> nextTopics)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TopicDetails() when $default != null:
return $default(_that.currentTopic,_that.previousTopics,_that.nextTopics);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'current_topic')  TopicInfo currentTopic, @JsonKey(name: 'previous_topics')  List<TopicInfo> previousTopics, @JsonKey(name: 'next_topics')  List<TopicInfo> nextTopics)  $default,) {final _that = this;
switch (_that) {
case _TopicDetails():
return $default(_that.currentTopic,_that.previousTopics,_that.nextTopics);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'current_topic')  TopicInfo currentTopic, @JsonKey(name: 'previous_topics')  List<TopicInfo> previousTopics, @JsonKey(name: 'next_topics')  List<TopicInfo> nextTopics)?  $default,) {final _that = this;
switch (_that) {
case _TopicDetails() when $default != null:
return $default(_that.currentTopic,_that.previousTopics,_that.nextTopics);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TopicDetails implements TopicDetails {
  const _TopicDetails({@JsonKey(name: 'current_topic') required this.currentTopic, @JsonKey(name: 'previous_topics') final  List<TopicInfo> previousTopics = const [], @JsonKey(name: 'next_topics') final  List<TopicInfo> nextTopics = const []}): _previousTopics = previousTopics,_nextTopics = nextTopics;
  factory _TopicDetails.fromJson(Map<String, dynamic> json) => _$TopicDetailsFromJson(json);

@override@JsonKey(name: 'current_topic') final  TopicInfo currentTopic;
 final  List<TopicInfo> _previousTopics;
@override@JsonKey(name: 'previous_topics') List<TopicInfo> get previousTopics {
  if (_previousTopics is EqualUnmodifiableListView) return _previousTopics;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_previousTopics);
}

 final  List<TopicInfo> _nextTopics;
@override@JsonKey(name: 'next_topics') List<TopicInfo> get nextTopics {
  if (_nextTopics is EqualUnmodifiableListView) return _nextTopics;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_nextTopics);
}


/// Create a copy of TopicDetails
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TopicDetailsCopyWith<_TopicDetails> get copyWith => __$TopicDetailsCopyWithImpl<_TopicDetails>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TopicDetailsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TopicDetails&&(identical(other.currentTopic, currentTopic) || other.currentTopic == currentTopic)&&const DeepCollectionEquality().equals(other._previousTopics, _previousTopics)&&const DeepCollectionEquality().equals(other._nextTopics, _nextTopics));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,currentTopic,const DeepCollectionEquality().hash(_previousTopics),const DeepCollectionEquality().hash(_nextTopics));

@override
String toString() {
  return 'TopicDetails(currentTopic: $currentTopic, previousTopics: $previousTopics, nextTopics: $nextTopics)';
}


}

/// @nodoc
abstract mixin class _$TopicDetailsCopyWith<$Res> implements $TopicDetailsCopyWith<$Res> {
  factory _$TopicDetailsCopyWith(_TopicDetails value, $Res Function(_TopicDetails) _then) = __$TopicDetailsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'current_topic') TopicInfo currentTopic,@JsonKey(name: 'previous_topics') List<TopicInfo> previousTopics,@JsonKey(name: 'next_topics') List<TopicInfo> nextTopics
});


@override $TopicInfoCopyWith<$Res> get currentTopic;

}
/// @nodoc
class __$TopicDetailsCopyWithImpl<$Res>
    implements _$TopicDetailsCopyWith<$Res> {
  __$TopicDetailsCopyWithImpl(this._self, this._then);

  final _TopicDetails _self;
  final $Res Function(_TopicDetails) _then;

/// Create a copy of TopicDetails
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentTopic = null,Object? previousTopics = null,Object? nextTopics = null,}) {
  return _then(_TopicDetails(
currentTopic: null == currentTopic ? _self.currentTopic : currentTopic // ignore: cast_nullable_to_non_nullable
as TopicInfo,previousTopics: null == previousTopics ? _self._previousTopics : previousTopics // ignore: cast_nullable_to_non_nullable
as List<TopicInfo>,nextTopics: null == nextTopics ? _self._nextTopics : nextTopics // ignore: cast_nullable_to_non_nullable
as List<TopicInfo>,
  ));
}

/// Create a copy of TopicDetails
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TopicInfoCopyWith<$Res> get currentTopic {
  
  return $TopicInfoCopyWith<$Res>(_self.currentTopic, (value) {
    return _then(_self.copyWith(currentTopic: value));
  });
}
}


/// @nodoc
mixin _$TopicInfo {

 String get topic;@JsonKey(name: 'topic_name_id') String get topicNameId;@JsonKey(name: 'text_data') String? get textData;
/// Create a copy of TopicInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TopicInfoCopyWith<TopicInfo> get copyWith => _$TopicInfoCopyWithImpl<TopicInfo>(this as TopicInfo, _$identity);

  /// Serializes this TopicInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TopicInfo&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.topicNameId, topicNameId) || other.topicNameId == topicNameId)&&(identical(other.textData, textData) || other.textData == textData));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,topic,topicNameId,textData);

@override
String toString() {
  return 'TopicInfo(topic: $topic, topicNameId: $topicNameId, textData: $textData)';
}


}

/// @nodoc
abstract mixin class $TopicInfoCopyWith<$Res>  {
  factory $TopicInfoCopyWith(TopicInfo value, $Res Function(TopicInfo) _then) = _$TopicInfoCopyWithImpl;
@useResult
$Res call({
 String topic,@JsonKey(name: 'topic_name_id') String topicNameId,@JsonKey(name: 'text_data') String? textData
});




}
/// @nodoc
class _$TopicInfoCopyWithImpl<$Res>
    implements $TopicInfoCopyWith<$Res> {
  _$TopicInfoCopyWithImpl(this._self, this._then);

  final TopicInfo _self;
  final $Res Function(TopicInfo) _then;

/// Create a copy of TopicInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? topic = null,Object? topicNameId = null,Object? textData = freezed,}) {
  return _then(_self.copyWith(
topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,topicNameId: null == topicNameId ? _self.topicNameId : topicNameId // ignore: cast_nullable_to_non_nullable
as String,textData: freezed == textData ? _self.textData : textData // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TopicInfo].
extension TopicInfoPatterns on TopicInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TopicInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TopicInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TopicInfo value)  $default,){
final _that = this;
switch (_that) {
case _TopicInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TopicInfo value)?  $default,){
final _that = this;
switch (_that) {
case _TopicInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String topic, @JsonKey(name: 'topic_name_id')  String topicNameId, @JsonKey(name: 'text_data')  String? textData)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TopicInfo() when $default != null:
return $default(_that.topic,_that.topicNameId,_that.textData);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String topic, @JsonKey(name: 'topic_name_id')  String topicNameId, @JsonKey(name: 'text_data')  String? textData)  $default,) {final _that = this;
switch (_that) {
case _TopicInfo():
return $default(_that.topic,_that.topicNameId,_that.textData);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String topic, @JsonKey(name: 'topic_name_id')  String topicNameId, @JsonKey(name: 'text_data')  String? textData)?  $default,) {final _that = this;
switch (_that) {
case _TopicInfo() when $default != null:
return $default(_that.topic,_that.topicNameId,_that.textData);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TopicInfo implements TopicInfo {
  const _TopicInfo({required this.topic, @JsonKey(name: 'topic_name_id') required this.topicNameId, @JsonKey(name: 'text_data') this.textData});
  factory _TopicInfo.fromJson(Map<String, dynamic> json) => _$TopicInfoFromJson(json);

@override final  String topic;
@override@JsonKey(name: 'topic_name_id') final  String topicNameId;
@override@JsonKey(name: 'text_data') final  String? textData;

/// Create a copy of TopicInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TopicInfoCopyWith<_TopicInfo> get copyWith => __$TopicInfoCopyWithImpl<_TopicInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TopicInfoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TopicInfo&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.topicNameId, topicNameId) || other.topicNameId == topicNameId)&&(identical(other.textData, textData) || other.textData == textData));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,topic,topicNameId,textData);

@override
String toString() {
  return 'TopicInfo(topic: $topic, topicNameId: $topicNameId, textData: $textData)';
}


}

/// @nodoc
abstract mixin class _$TopicInfoCopyWith<$Res> implements $TopicInfoCopyWith<$Res> {
  factory _$TopicInfoCopyWith(_TopicInfo value, $Res Function(_TopicInfo) _then) = __$TopicInfoCopyWithImpl;
@override @useResult
$Res call({
 String topic,@JsonKey(name: 'topic_name_id') String topicNameId,@JsonKey(name: 'text_data') String? textData
});




}
/// @nodoc
class __$TopicInfoCopyWithImpl<$Res>
    implements _$TopicInfoCopyWith<$Res> {
  __$TopicInfoCopyWithImpl(this._self, this._then);

  final _TopicInfo _self;
  final $Res Function(_TopicInfo) _then;

/// Create a copy of TopicInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? topic = null,Object? topicNameId = null,Object? textData = freezed,}) {
  return _then(_TopicInfo(
topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,topicNameId: null == topicNameId ? _self.topicNameId : topicNameId // ignore: cast_nullable_to_non_nullable
as String,textData: freezed == textData ? _self.textData : textData // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
