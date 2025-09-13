// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Note _$NoteFromJson(Map<String, dynamic> json) => _Note(
  title: json['title'] as String,
  subject: json['subject'] as String,
  date: json['date'] as String,
  topicNameId: json['topicNameId'] as String,
  htmlContent: json['htmlContent'] as String,
  key: json['key'] as String,
);

Map<String, dynamic> _$NoteToJson(_Note instance) => <String, dynamic>{
  'title': instance.title,
  'subject': instance.subject,
  'date': instance.date,
  'topicNameId': instance.topicNameId,
  'htmlContent': instance.htmlContent,
  'key': instance.key,
};
