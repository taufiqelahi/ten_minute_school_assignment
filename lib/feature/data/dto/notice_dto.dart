import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:school_notice/feature/domain/entities/notice.dart';
import 'package:school_notice/feature/domain/entities/notice_category.dart';

part 'notice_dto.freezed.dart';
part 'notice_dto.g.dart';

@freezed
abstract class NoticeDto with _$NoticeDto {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory NoticeDto({
    required String id,
    required String category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required DateTime publishedAt,
    @Default(false) bool isRead,
    String? linkUrl,
    String? linkLabel,
  }) = _NoticeDto;

  const NoticeDto._();

  factory NoticeDto.fromJson(Map<String, dynamic> json) =>
      _$NoticeDtoFromJson(json);

  Notice toEntity({required bool isRead}) {
    return Notice(
      id: id,
      category: NoticeCategory.fromKey(category),
      titleEn: titleEn,
      titleBn: titleBn,
      bodyEn: bodyEn,
      bodyBn: bodyBn,
      publishedAt: publishedAt,
      isRead: isRead,
      linkUrl: linkUrl,
      linkLabel: linkLabel,
    );
  }
}

@freezed
abstract class NoticesResponseDto with _$NoticesResponseDto {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory NoticesResponseDto({
    required DateTime serverTime,
    required List<NoticeDto> notices,
  }) = _NoticesResponseDto;

  factory NoticesResponseDto.fromJson(Map<String, dynamic> json) =>
      _$NoticesResponseDtoFromJson(json);
}