import 'package:freezed_annotation/freezed_annotation.dart';

part 'note_model.freezed.dart';
part 'note_model.g.dart';

@freezed
abstract class Note with _$Note {
  const factory Note({
    required String title,
    required String subject,
    required String date,
    required String topicNameId,
    required String htmlContent,
    required String key,
  }) = _Note;

  factory Note.fromJson(Map<String, dynamic> json) => _$NoteFromJson(json);
}
