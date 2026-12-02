class HelpSupportItemModel {
  final String title;
  final String subtitle;
  final String iconPath;

  /// Opened when the row is tapped (e.g. `mailto:...`); null for a row that
  /// does nothing yet.
  final String? link;

  const HelpSupportItemModel({
    required this.title,
    required this.subtitle,
    required this.iconPath,
    this.link,
  });
}
