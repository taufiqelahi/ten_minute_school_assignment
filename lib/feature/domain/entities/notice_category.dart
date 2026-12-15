enum NoticeCategory {
  general,
  exams,
  classes;

  static NoticeCategory fromKey(String? key) {
    return NoticeCategory.values.firstWhere(
          (category) => category.name == key,
      orElse: () => NoticeCategory.general,
    );
  }
}
