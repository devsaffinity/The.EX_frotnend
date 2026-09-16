import 'package:get/get.dart';
import 'package:gathera/modules/access_code/access_code_binding.dart';
import 'package:gathera/modules/access_code/access_code_screen.dart';
import 'package:gathera/modules/community/community_binding.dart';
import 'package:gathera/modules/community/community_screen.dart';
import 'package:gathera/modules/content_detail/content_detail_binding.dart';
import 'package:gathera/modules/content_detail/content_detail_screen.dart';
import 'package:gathera/modules/content_list/content_list_binding.dart';
import 'package:gathera/modules/content_list/content_list_screen.dart';
import 'package:gathera/modules/paywall/paywall_binding.dart';
import 'package:gathera/modules/paywall/paywall_screen.dart';
import 'package:gathera/modules/saved_content/saved_content_binding.dart';
import 'package:gathera/modules/saved_content/saved_content_screen.dart';
import 'package:gathera/modules/community_chat/community_chat_binding.dart';
import 'package:gathera/modules/community_chat/community_chat_screen.dart';
import 'package:gathera/modules/edit_profile/edit_profile_binding.dart';
import 'package:gathera/modules/edit_profile/edit_profile_screen.dart';
import 'package:gathera/modules/event_schedule/event_schedule_binding.dart';
import 'package:gathera/modules/event_schedule/event_schedule_screen.dart';
import 'package:gathera/modules/group_detail/group_detail_binding.dart';
import 'package:gathera/modules/group_detail/group_detail_screen.dart';
import 'package:gathera/modules/help_support/help_support_binding.dart';
import 'package:gathera/modules/help_support/help_support_screen.dart';
import 'package:gathera/modules/home/home_binding.dart';
import 'package:gathera/modules/home/home_screen.dart';
import 'package:gathera/modules/home_demo/home_demo_binding.dart';
import 'package:gathera/modules/home_demo/home_demo_screen.dart';
import 'package:gathera/modules/hotel_booking/hotel_booking_binding.dart';
import 'package:gathera/modules/hotel_booking/hotel_booking_screen.dart';
import 'package:gathera/modules/hotel_detail/hotel_detail_binding.dart';
import 'package:gathera/modules/hotel_detail/hotel_detail_screen.dart';
import 'package:gathera/modules/legal_policies/legal_policies_binding.dart';
import 'package:gathera/modules/legal_policies/legal_policies_screen.dart';
import 'package:gathera/modules/login/login_binding.dart';
import 'package:gathera/modules/login/login_screen.dart';
import 'package:gathera/modules/membership/membership_binding.dart';
import 'package:gathera/modules/membership/membership_screen.dart';
import 'package:gathera/modules/my_tickets/my_tickets_binding.dart';
import 'package:gathera/modules/my_tickets/my_tickets_screen.dart';
import 'package:gathera/modules/notification/notification_binding.dart';
import 'package:gathera/modules/notification/notification_screen.dart';
import 'package:gathera/modules/notification_settings/notification_settings_binding.dart';
import 'package:gathera/modules/notification_settings/notification_settings_screen.dart';
import 'package:gathera/modules/plan_detail/plan_detail_binding.dart';
import 'package:gathera/modules/plan_detail/plan_detail_screen.dart';
import 'package:gathera/modules/profile/profile_binding.dart';
import 'package:gathera/modules/profile/profile_screen.dart';
import 'package:gathera/modules/saved_hotels/saved_hotels_binding.dart';
import 'package:gathera/modules/saved_hotels/saved_hotels_screen.dart';
import 'package:gathera/modules/saved_sessions/saved_sessions_binding.dart';
import 'package:gathera/modules/saved_sessions/saved_sessions_screen.dart';
import 'package:gathera/modules/splash/splash_binding.dart';
import 'package:gathera/modules/splash/splash_screen.dart';
import 'package:gathera/modules/speakers/speakers_binding.dart';
import 'package:gathera/modules/speakers/speakers_screen.dart';
import 'package:gathera/modules/session_detail/session_detail_binding.dart';
import 'package:gathera/modules/session_detail/session_detail_screen.dart';
import 'package:gathera/modules/speaker_profile/speaker_profile_binding.dart';
import 'package:gathera/modules/speaker_profile/speaker_profile_screen.dart';
import 'package:gathera/modules/subscription/subscription_binding.dart';
import 'package:gathera/modules/subscription/subscription_screen.dart';
import 'package:gathera/modules/subscription_plans/subscription_plans_binding.dart';
import 'package:gathera/modules/subscription_plans/subscription_plans_screen.dart';
import 'package:gathera/modules/ticket_detail/ticket_detail_binding.dart';
import 'package:gathera/modules/ticket_detail/ticket_detail_screen.dart';
import 'package:gathera/modules/ticket_purchase/ticket_purchase_binding.dart';
import 'package:gathera/modules/ticket_purchase/ticket_purchase_screen.dart';
import 'package:gathera/modules/update_detail/update_detail_binding.dart';
import 'package:gathera/modules/update_detail/update_detail_screen.dart';
import 'package:gathera/modules/updates/updates_binding.dart';
import 'package:gathera/modules/updates/updates_screen.dart';
import 'package:gathera/modules/welcome/welcome_binding.dart';
import 'package:gathera/modules/welcome/welcome_screen.dart';
import 'package:gathera/routes/app_routes.dart';

class AppPages {
  AppPages._();

  static const String initial = AppRoutes.splash;

  static final List<GetPage<dynamic>> routes = <GetPage<dynamic>>[
    GetPage<SplashScreen>(
      name: AppRoutes.splash,
      page: SplashScreen.new,
      binding: SplashBinding(),
    ),
    GetPage<LoginScreen>(
      name: AppRoutes.login,
      page: LoginScreen.new,
      binding: LoginBinding(),
    ),
    GetPage<WelcomeScreen>(
      name: AppRoutes.welcome,
      page: WelcomeScreen.new,
      binding: WelcomeBinding(),
    ),
    GetPage<AccessCodeScreen>(
      name: AppRoutes.accessCode,
      page: AccessCodeScreen.new,
      binding: AccessCodeBinding(),
    ),
    GetPage<CommunityScreen>(
      name: AppRoutes.community,
      page: CommunityScreen.new,
      binding: CommunityBinding(),
      transition: Transition.noTransition,
    ),
    GetPage<CommunityChatScreen>(
      name: AppRoutes.communityChat,
      page: CommunityChatScreen.new,
      binding: CommunityChatBinding(),
    ),
    GetPage<GroupDetailScreen>(
      name: AppRoutes.groupDetail,
      page: GroupDetailScreen.new,
      binding: GroupDetailBinding(),
    ),
    GetPage<EventScheduleScreen>(
      name: AppRoutes.eventSchedule,
      page: EventScheduleScreen.new,
      binding: EventScheduleBinding(),
      transition: Transition.noTransition,
    ),
    GetPage<HomeScreen>(
      name: AppRoutes.home,
      page: HomeScreen.new,
      binding: HomeBinding(),
      transition: Transition.noTransition,
    ),
    GetPage<HomeDemoScreen>(
      name: AppRoutes.homeDemo,
      page: HomeDemoScreen.new,
      binding: HomeDemoBinding(),
    ),
    GetPage<NotificationScreen>(
      name: AppRoutes.notification,
      page: NotificationScreen.new,
      binding: NotificationBinding(),
    ),
    GetPage<SpeakersScreen>(
      name: AppRoutes.speakers,
      page: SpeakersScreen.new,
      binding: SpeakersBinding(),
    ),
    GetPage<SessionDetailScreen>(
      name: AppRoutes.sessionDetail,
      page: SessionDetailScreen.new,
      binding: SessionDetailBinding(),
    ),
    GetPage<SpeakerProfileScreen>(
      name: AppRoutes.speakerProfile,
      page: SpeakerProfileScreen.new,
      binding: SpeakerProfileBinding(),
    ),
    GetPage<UpdatesScreen>(
      name: AppRoutes.updatesPage,
      page: UpdatesScreen.new,
      binding: UpdatesBinding(),
      transition: Transition.noTransition,
    ),
    GetPage<UpdateDetailScreen>(
      name: AppRoutes.updateDetail,
      page: UpdateDetailScreen.new,
      binding: UpdateDetailBinding(),
    ),
    GetPage<TicketPurchaseScreen>(
      name: AppRoutes.ticketPurchasePage,
      page: TicketPurchaseScreen.new,
      binding: TicketPurchaseBinding(),
    ),
    GetPage<TicketDetailScreen>(
      name: AppRoutes.ticketDetail,
      page: TicketDetailScreen.new,
      binding: TicketDetailBinding(),
    ),
    GetPage<HotelBookingScreen>(
      name: AppRoutes.hotelBooking,
      page: HotelBookingScreen.new,
      binding: HotelBookingBinding(),
    ),
    GetPage<HotelDetailScreen>(
      name: AppRoutes.hotelDetail,
      page: HotelDetailScreen.new,
      binding: HotelDetailBinding(),
    ),
    GetPage<ProfileScreen>(
      name: AppRoutes.profilePage,
      page: ProfileScreen.new,
      binding: ProfileBinding(),
      transition: Transition.noTransition,
    ),
    GetPage<EditProfileScreen>(
      name: AppRoutes.editProfile,
      page: EditProfileScreen.new,
      binding: EditProfileBinding(),
    ),
    GetPage<LegalPoliciesScreen>(
      name: AppRoutes.legalPolicies,
      page: LegalPoliciesScreen.new,
      binding: LegalPoliciesBinding(),
    ),
    GetPage<NotificationSettingsScreen>(
      name: AppRoutes.notificationSettings,
      page: NotificationSettingsScreen.new,
      binding: NotificationSettingsBinding(),
    ),
    GetPage<SavedSessionsScreen>(
      name: AppRoutes.savedSessions,
      page: SavedSessionsScreen.new,
      binding: SavedSessionsBinding(),
    ),
    GetPage<SavedHotelsScreen>(
      name: AppRoutes.savedHotels,
      page: SavedHotelsScreen.new,
      binding: SavedHotelsBinding(),
    ),
    GetPage<MyTicketsScreen>(
      name: AppRoutes.myTicketsPage,
      page: MyTicketsScreen.new,
      binding: MyTicketsBinding(),
    ),
    GetPage<MembershipScreen>(
      name: AppRoutes.membershipPage,
      page: MembershipScreen.new,
      binding: MembershipBinding(),
    ),
    GetPage<SubscriptionScreen>(
      name: AppRoutes.subscriptionPage,
      page: SubscriptionScreen.new,
      binding: SubscriptionBinding(),
    ),
    GetPage<SubscriptionPlansScreen>(
      name: AppRoutes.subscriptionPlansPage,
      page: SubscriptionPlansScreen.new,
      binding: SubscriptionPlansBinding(),
    ),
    GetPage<PlanDetailScreen>(
      name: AppRoutes.planDetailPage,
      page: PlanDetailScreen.new,
      binding: PlanDetailBinding(),
    ),
    GetPage<HelpSupportScreen>(
      name: AppRoutes.helpSupportPage,
      page: HelpSupportScreen.new,
      binding: HelpSupportBinding(),
    ),
    GetPage<ContentListScreen>(
      name: AppRoutes.contentList,
      page: ContentListScreen.new,
      binding: ContentListBinding(),
    ),
    GetPage<ContentDetailScreen>(
      name: AppRoutes.contentDetail,
      page: ContentDetailScreen.new,
      binding: ContentDetailBinding(),
    ),
    GetPage<SavedContentScreen>(
      name: AppRoutes.savedContent,
      page: SavedContentScreen.new,
      binding: SavedContentBinding(),
    ),
    GetPage<PaywallScreen>(
      name: AppRoutes.paywall,
      page: PaywallScreen.new,
      binding: PaywallBinding(),
    ),
  ];
}
