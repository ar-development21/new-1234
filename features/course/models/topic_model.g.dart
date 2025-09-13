// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'topic_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Topic _$TopicFromJson(Map<String, dynamic> json) => _Topic(
  topic: json['topic'] as String,
  descriptionSeo: json['description_seo'] as String?,
  topicNameId: json['topic_name_id'] as String,
);

Map<String, dynamic> _$TopicToJson(_Topic instance) => <String, dynamic>{
  'topic': instance.topic,
  'description_seo': instance.descriptionSeo,
  'topic_name_id': instance.topicNameId,
};

_TopicDetails _$TopicDetailsFromJson(Map<String, dynamic> json) =>
    _TopicDetails(
      currentTopic: TopicInfo.fromJson(
        json['current_topic'] as Map<String, dynamic>,
      ),
      previousTopics:
          (json['previous_topics'] as List<dynamic>?)
              ?.map((e) => TopicInfo.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      nextTopics:
          (json['next_topics'] as List<dynamic>?)
              ?.map((e) => TopicInfo.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$TopicDetailsToJson(_TopicDetails instance) =>
    <String, dynamic>{
      'current_topic': instance.currentTopic,
      'previous_topics': instance.previousTopics,
      'next_topics': instance.nextTopics,
    };

_TopicInfo _$TopicInfoFromJson(Map<String, dynamic> json) => _TopicInfo(
  topic: json['topic'] as String,
  topicNameId: json['topic_name_id'] as String,
  textData: json['text_data'] as String?,
);

Map<String, dynamic> _$TopicInfoToJson(_TopicInfo instance) =>
    <String, dynamic>{
      'topic': instance.topic,
      'topic_name_id': instance.topicNameId,
      'text_data': instance.textData,
    };
