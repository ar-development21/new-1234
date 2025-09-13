// features/course/models/topic_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'topic_model.freezed.dart';
part 'topic_model.g.dart';

@freezed
abstract class Topic with _$Topic {
  const factory Topic({
    required String topic,
    @JsonKey(name: 'description_seo') String? descriptionSeo,
    @JsonKey(name: 'topic_name_id') required String topicNameId,
  }) = _Topic;

  factory Topic.fromJson(Map<String, dynamic> json) => _$TopicFromJson(json);
}

@freezed
abstract class TopicDetails with _$TopicDetails {
  const factory TopicDetails({
    @JsonKey(name: 'current_topic') required TopicInfo currentTopic,
    @JsonKey(name: 'previous_topics') @Default([]) List<TopicInfo> previousTopics,
    @JsonKey(name: 'next_topics') @Default([]) List<TopicInfo> nextTopics,
  }) = _TopicDetails;

  factory TopicDetails.fromJson(Map<String, dynamic> json) =>
      _$TopicDetailsFromJson(json);
}

@freezed
abstract class TopicInfo with _$TopicInfo {
  const factory TopicInfo({
    required String topic,
    @JsonKey(name: 'topic_name_id') required String topicNameId,
    @JsonKey(name: 'text_data') String? textData,
  }) = _TopicInfo;

  factory TopicInfo.fromJson(Map<String, dynamic> json) =>
      _$TopicInfoFromJson(json);
}
