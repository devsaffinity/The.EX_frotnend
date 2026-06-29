class HomeModel {
  final String userName;
  final String greeting;
  final int daysLeft;
  final List<HomeQuickActionModel> quickActions;
  final List<HomeSpeakerModel> speakers;
  final List<HomeScheduleModel> schedule;
  final List<HomeBottomNavModel> bottomNavItems;

  const HomeModel({
    required this.userName,
    required this.greeting,
    required this.daysLeft,
    required this.quickActions,
    required this.speakers,
    required this.schedule,
    required this.bottomNavItems,
  });
}

class HomeQuickActionModel {
  final String title;
  final String subtitle;
  final String cta;
  final String iconPath; // 👈 ADD THIS

  HomeQuickActionModel({
    required this.title,
    required this.subtitle,
    required this.cta,
    required this.iconPath,
  });
}
class HomeSpeakerModel {
  final String imagePath;
  final String label;
  final String name;
  final String role;

  const HomeSpeakerModel({
    required this.imagePath,
    required this.label,
    required this.name,
    required this.role,
  });
}

class HomeScheduleModel {
  final String time;
  final String period; // 👈 ADD THIS
  final String title;
  final String subtitle;
  final String tag;

  const HomeScheduleModel({
    required this.time,
    required this.period, // 👈 ADD
    required this.title,
    required this.subtitle,
    required this.tag,
  });
}
class HomeBottomNavModel {
  final String iconPath;
  final String label;

  const HomeBottomNavModel({
    required this.iconPath,
    required this.label,
  });
}
