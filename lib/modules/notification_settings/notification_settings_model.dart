class NotificationSettingModel {
  final String groupTitle;
  final String title;
  final String subtitle;
  final bool isEnabled;

  const NotificationSettingModel({
    required this.groupTitle,
    required this.title,
    required this.subtitle,
    required this.isEnabled,
  });

  NotificationSettingModel copyWith({
    bool? isEnabled,
  }) {
    return NotificationSettingModel(
      groupTitle: groupTitle,
      title: title,
      subtitle: subtitle,
      isEnabled: isEnabled ?? this.isEnabled,
    );
  }
}
