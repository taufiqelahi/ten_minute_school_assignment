import 'package:easy_localization/easy_localization.dart';
import 'package:intl/intl.dart';

/// "Just now", "12 min ago", "2 h ago", "Yesterday", "Mon", "27 Feb".
/// [now] is the server time that came with the data.
String formatNoticeTime(
  DateTime publishedAt,
  DateTime now,
  String languageCode,
) {
  final published = publishedAt.toLocal();
  final current = now.toLocal();
  final diff = current.difference(published);

  if (diff.inMinutes < 1) return 'time.just_now'.tr();

  final numbers = NumberFormat.decimalPattern(languageCode);
  if (diff.inMinutes < 60) {
    return 'time.minutes_ago'.tr(args: [numbers.format(diff.inMinutes)]);
  }

  final dayGap = DateTime.utc(current.year, current.month, current.day)
      .difference(DateTime.utc(published.year, published.month, published.day))
      .inDays;
  if (dayGap == 0) {
    return 'time.hours_ago'.tr(args: [numbers.format(diff.inHours)]);
  }
  if (dayGap == 1) return 'time.yesterday'.tr();
  if (dayGap < 7) return DateFormat.E(languageCode).format(published);
  return DateFormat.MMMd(languageCode).format(published);
}
