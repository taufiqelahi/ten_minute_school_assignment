// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NoticeDto _$NoticeDtoFromJson(Map<String, dynamic> json) => _NoticeDto(
  id: json['id'] as String,
  category: json['category'] as String,
  titleEn: json['titleEn'] as String,
  titleBn: json['titleBn'] as String,
  bodyEn: json['bodyEn'] as String,
  bodyBn: json['bodyBn'] as String,
  publishedAt: DateTime.parse(json['publishedAt'] as String),
  isRead: json['isRead'] as bool? ?? false,
  linkUrl: json['linkUrl'] as String?,
  linkLabel: json['linkLabel'] as String?,
);

Map<String, dynamic> _$NoticeDtoToJson(_NoticeDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category': instance.category,
      'titleEn': instance.titleEn,
      'titleBn': instance.titleBn,
      'bodyEn': instance.bodyEn,
      'bodyBn': instance.bodyBn,
      'publishedAt': instance.publishedAt.toIso8601String(),
      'isRead': instance.isRead,
      'linkUrl': instance.linkUrl,
      'linkLabel': instance.linkLabel,
    };

_NoticesResponseDto _$NoticesResponseDtoFromJson(Map<String, dynamic> json) =>
    _NoticesResponseDto(
      serverTime: DateTime.parse(json['serverTime'] as String),
      notices: (json['notices'] as List<dynamic>)
          .map((e) => NoticeDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NoticesResponseDtoToJson(_NoticesResponseDto instance) =>
    <String, dynamic>{
      'serverTime': instance.serverTime.toIso8601String(),
      'notices': instance.notices,
    };
