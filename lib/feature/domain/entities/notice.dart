import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:school_notice/feature/domain/entities/notice_category.dart';

part 'notice.freezed.dart';

@freezed
abstract class Notice with _$Notice {
  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required DateTime publishedAt,
    required bool isRead,
    String? linkUrl,
    String? linkLabel,
  }) = _Notice;

  const Notice._();

  String title(String languageCode) => languageCode == 'bn' ? titleBn : titleEn;

  String body(String languageCode) => languageCode == 'bn' ? bodyBn : bodyEn;

  bool get hasLink => linkUrl?.isNotEmpty ?? false;
}
