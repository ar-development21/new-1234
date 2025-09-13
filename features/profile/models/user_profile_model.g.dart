// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserProfile _$UserProfileFromJson(Map<String, dynamic> json) => _UserProfile(
  userName: json['userName'] as String,
  userEmail: json['userEmail'] as String,
  userPhotoUrl: json['userPhotoUrl'] as String?,
  dailyLearningGoals: json['dailyLearningGoals'] as String,
  appVersion: json['appVersion'] as String,
  userPreference: json['userPreference'] as String?,
);

Map<String, dynamic> _$UserProfileToJson(_UserProfile instance) =>
    <String, dynamic>{
      'userName': instance.userName,
      'userEmail': instance.userEmail,
      'userPhotoUrl': instance.userPhotoUrl,
      'dailyLearningGoals': instance.dailyLearningGoals,
      'appVersion': instance.appVersion,
      'userPreference': instance.userPreference,
    };
