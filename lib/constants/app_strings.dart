class AppStrings {
  AppStrings._();

  static const String appName = 'THE.EX';
  static const String fontFamily = 'Outfit';
  static const String vantage = 'THE.EX';

  // Empty / loading states for Firestore-backed lists.
  static const String noSpeakersYet = 'No speakers announced yet';
  static const String noSessionsYet = 'No sessions scheduled yet';
  static const String noEventsYet = 'No events scheduled yet';
  static const String noUpdatesYet = 'No updates yet';
  static const String noMessagesYet = 'No messages yet. Say hello!';
  static const String goodAfternoon = 'Good Afternoon';
  static const String goodEvening = 'Good Evening';
  static const String pm = 'PM';
  static const String communityMember = 'Community Member';
  static const String recording = 'Recording…';
  static const String favorited = 'Favorited';
  static const String setAReminder = 'Set a Reminder';
  static const String reminderDate = 'Date';
  static const String reminderTime = 'Time';
  static const String selectLabel = 'Select';
  static const String confirm = 'Confirm';
  // Content library.
  static const String contentLibrary = 'Content Library';
  static const String contentLibrarySubtitle = 'Talks, guides & resources';
  static const String browse = 'Browse';
  static const String contentTitle = 'Content';
  static const String downloadPdf = 'Download PDF';
  static const String savedContent = 'Saved Content';
  static const String noContentYet = 'No content available yet';
  static const String noSavedContentYet = 'No saved content yet';
  static const String byAuthor = 'By';
  static const String contentsLabel = 'Contents';
  static const String contentLibraryLockedSubtitle =
      'Premium · unlock talks & guides';
  static const String unlock = 'Unlock';
  // Paywall.
  static const String unlockContentLibrary = 'Unlock Content Library';
  static const String paywallSubtitle =
      'Get unlimited access to expert talks, guides & resources';
  static const String paywallFeatureOne = 'Full library of expert articles';
  static const String paywallFeatureTwo = 'Save favourites & download as PDF';
  static const String paywallFeatureThree = 'New content added regularly';
  static const String subscribe = 'Subscribe';
  static const String skip = 'Skip';
  static const String cancelSubscription = 'Cancel Subscription';
  static const String noActiveSubscription2 =
      'You have no active subscription.';
  static const String cancelSubscriptionTitle = 'Cancel Subscription';
  static const String cancelSubscriptionBody =
      'Subscriptions are managed by the app store. You\'ll be taken there to '
      'cancel or manage your plan.';
  static const String manageInStore = 'Manage in Store';
  static const String couldNotOpenStore =
      'Could not open subscription management.';
  static const String restorePurchases = 'Restore Purchases';
  static const String plansUnavailable =
      'Plans are being set up. Please check back soon.';
  static const String contentUnlocked = 'Content Library unlocked!';
  static const String purchasesRestored = 'Purchases restored';
  static const String noActiveSubscription = 'No active subscription found';
  // Subscription disclosures required by App Store Review guideline 3.1.2:
  // the purchase screen must state the terms and link to Terms / Privacy.
  static const String termsOfUse = 'Terms of Use';
  static const String privacyPolicyLink = 'Privacy Policy';
  static const String autoRenewNotice =
      'Payment is charged to your Apple ID at confirmation of purchase. '
      'Subscriptions renew automatically unless cancelled at least 24 hours '
      'before the end of the current period. Manage or cancel anytime in your '
      'App Store account settings.';
  static const String freeSuffix = 'free';
  static const String thenPrefix = 'then';

  /// Shown after a successful purchase: the subscription and the Content
  /// Library are the same thing to the user, so the confirmation leads there
  /// rather than dropping them back on Home.
  static const String exploreContentLibrary = 'Explore Content Library';
  static const String savedContentLocked =
      'Unlock the Content Library from Home to save and view articles.';
  static const String signedOutTitle = 'Signed out';
  static const String signedOutOtherDevice =
      'Your account was signed in on another device.';
  static const String preparingPdf = 'Preparing PDF…';
  // Community option feedback.
  static const String allMarkedRead = 'All channels marked as read';
  static const String noPinnedYet = 'No pinned channels yet';
  static const String communityAdminManaged =
      'New communities are managed by your event admins';
  static const String noBlockedMembers = 'No blocked members';
  static const String notificationsMuted = 'Notifications muted';
  static const String notificationsUnmuted = 'Notifications unmuted';
  static const String groupRenamed = 'Group name updated';
  static const String addMembersInfo = 'Members are added by community admins';
  static const String renameGroup = 'Rename Group';
  static const String groupName = 'Group name';
  static const String save = 'Save';
  static const String searchMembersHint = 'Search members';
  static const String creatorsCommandCenter = 'The Creator’s Command\nCenter';
  static const String signIn = 'Sign In';
  static const String login = 'Log In';
  static const String authWelcome = 'Welcome!';
  static const String authSubtitle = 'Enter details below to continue.';
  static const String emailPhoneNumber = 'Email/Phone Number';
  static const String password = 'Password';
  static const String rememberMe = 'Remember me';
  static const String forgotPassword = 'Forgot Password?';
  static const String continueWith = 'Or Continue With';
  static const String dontHaveAccount = 'Don’t have an account?';
  static const String createOne = 'Create one!';
  static const String privacyTerms =
      'By processing you agree to the Privacy Policy\nand Terms & Conditions';
  static const String welcomeTitle = 'Welcome to Your THE.EX';
  static const String welcomeSubtitle =
      'Enter your access code to unlock your event experience and connect with your cohort.';
  static const String enterAccessCode = 'Enter Access Code';
  static const String chooseYourPath = 'Choose Your Path';
  static const String selectYourGroup = 'Select your group to continue';
  // First-login welcome / content preview.
  static const String welcomeAboard = 'Welcome aboard';
  static const String welcomePreviewSubtitle =
      'Here\'s what\'s waiting for you inside';
  static const String previewAnnouncementsTitle = 'Announcements';
  static const String previewAnnouncementsBody =
      'Stay on top of the latest event updates and news.';
  static const String previewCommunityTitle = 'Community';
  static const String previewCommunityBody =
      'Connect with your private circle and cohort discussions.';
  static const String previewContentTitle = 'Content Library';
  static const String previewContentBody =
      'Expert talks, guides and resources in one place.';
  static const String previewScheduleTitle = 'Schedule & Speakers';
  static const String previewScheduleBody =
      'Browse sessions and get to know the featured speakers.';
  static const String getStarted = 'Get Started';
  // ---- Branded onboarding: THE.EX / MAN.EX / GAL.EX ----------------------
  static const String welcomeToPrefix = 'Welcome to';
  static const String brandTheEx = 'THE.EX';
  static const String brandManEx = 'MAN.EX';
  static const String brandGalEx = 'GAL.EX';
  // THE.EX "what is this" section.
  static const String theExTagline = 'A MOVEMENT WHERE GROWTH HAPPENS TOGETHER';
  static const String theExAbout =
      'THE.EX is a purpose-driven platform designed to help you know who you '
      'are, grow in your identity, and walk boldly in your God-given purpose. '
      'Through community, teaching, practical tools, and real conversations, '
      'THE.EX creates intentional spaces for women, men, and the next '
      'generation to grow — together.';
  static const String pillarPeople = 'PEOPLE';
  static const String pillarPeopleSub = 'REAL COMMUNITY';
  static const String pillarPurpose = 'PURPOSE';
  static const String pillarPurposeSub = 'PRACTICAL TEACHING';
  static const String pillarProcess = 'PROCESS';
  static const String pillarProcessSub = 'TOOLS FOR GROWTH';
  // MAN.EX brand intro.
  static const String manExTagline = 'WHERE PURPOSE IS BUILT';
  static const String manExAbout =
      'MAN.EX is a space for men to be equipped, challenged, and supported to '
      'walk boldly in their God-given purpose. Through real conversations, '
      'practical tools, and a community of like-minded men, MAN.EX helps you '
      'build a stronger foundation — in your faith, your family, your '
      'character, and your future.';
  static const String pillarBuild = 'BUILD';
  static const String pillarGrow = 'GROW';
  static const String pillarLead = 'LEAD';
  // GAL.EX brand intro.
  static const String galExTagline = 'WHERE PURPOSE BLOOMS';
  static const String galExAbout =
      'GAL.EX is a space for women to be seen, supported, and equipped to walk '
      'boldly in their God-given purpose. Through real conversations, practical '
      'tools, and a faith-centered community, GAL.EX helps you heal, grow, and '
      'bloom into the woman you were created to be.';
  static const String pillarHeal = 'HEAL';
  static const String pillarBloom = 'BLOOM';
  // Welcome-aboard preview (branded).
  static const String welcomePreviewInsidePrefix =
      'Here\'s what\'s waiting for you inside';
  static const String mensPath = 'Men\'s Path';
  static const String mensPathSubtitle = 'Access for men cohort';
  static const String womensPath = 'Women\'s Path';
  static const String womensPathSubtitle = 'Access for women cohort';
  static const String galEx = 'GAL.EX';
  static const String galExSubtitle = 'Where Purpose Blooms';
  static const String manEx = 'MAN.EX';
  static const String manExSubtitle = 'Where Purpose is Built';
  static const String select = 'Select';
  static const String continueText = 'Continue';
  static const String membership = 'Membership';
  static const String continueYourJourney = 'Continue Your Journey';
  static const String continueJourneySubtitle =
      'Stay connected with your private community\nafter the event.';
  static const String lifelongCohortAccess = 'Lifelong cohort access';
  static const String lifelongCohortAccessBody =
      'Stay connected with your group long after the\nprogram ends';
  static const String fullResourceLibrary = 'Full resource library';
  static const String fullResourceLibraryBody =
      'All sessions, worksheets & recordings — always\navailable';
  static const String liveMonthlyCalls = 'Live monthly calls';
  static const String liveMonthlyCallsBody =
      'Exclusive Q&As with facilitators and guest speakers';
  static const String viewPlans = 'View Plans';
  static const String subscriptionPlans = 'Subscription Plans';
  static const String selectSuitablePlan = 'Select suitable plan for yourself';
  static const String monthlyPlan = 'Monthly Plan';
  static const String quarterlyPlan = 'Quarterly Plan';
  static const String yearlyPlan = 'Yearly Plan';
  static const String popular = 'Popular';
  static const String perMonth = '/ month';
  static const String perQuarter = '/ quarter';
  static const String perYear = '/ year';
  static const String monthlyPrice = '\$24';
  static const String quarterlyPrice = '\$49';
  static const String yearlyPrice = '\$149';
  static const String planFeatureCommunity = 'Full community access';
  static const String planFeatureLibrary = 'Resource library';
  static const String planFeatureCalls = 'Live monthly calls';
  static const String subscribeNow = 'Subscribe Now';
  static const String planDetail = 'Plan Detail';
  static const String monthlyPlanDescription =
      'Get started with essential tools to manage your team.\nits ideal for small teams';
  static const String price = 'Price';
  static const String privateCommunityAccess = 'Private community access';
  static const String exclusiveCohortConversations =
      'Exclusive cohort conversations';
  static const String futureEventAnnouncements = 'Future event announcements';
  static const String premiumPostEventContent = 'Premium post-event content';
  static const String speakerEngagementOpportunities =
      'Speaker engagement opportunities';
  static const String priorityEventInvitations = 'Priority event invitations';
  static const String membersOnlyResources = 'Members-only resources';
  static const String totalAmount = 'Total Amount';
  static const String totalAmountValue = '\$49.20';
  static const String renewsMonthlyCancelAnytime =
      'Renews monthly, cancel anytime';
  static const String renews = 'Renews';
  static const String cancelAnytime = 'cancel anytime';
  static const String oneTimePaymentNote = 'One-time payment · lifetime access';
  static const String proceedToPayment = 'Proceed to Payment';
  static const String continueToSecurePayment = 'Continue to Secure\nPayment';
  static const String continueToSecurePaymentBody =
      'You will be redirected outside the app to complete payment securely.';
  static const String subscriptionActivated = 'Subscription Activated';
  static const String subscriptionActivatedBody =
      'You have been subscribed access to\nyour private community.';
  static const String goToHome = 'Go to Home';
  static const String subscriptionFailed = 'Subscription Failed';
  static const String subscriptionFailedBody =
      'Your Payment could not be confirmed.';
  static const String submit = 'Submit';
  static const String welcomeSarah = 'Welcome Sarah';
  static const String goodMorning = 'Good Morning';
  static const String searchHint = 'Search Events, Organizers';
  static const String upcoming = 'Upcoming';
  static const String eventCountdown = '12';
  static const String daysLeft = 'Days left until the event';
  static const String viewSchedule = 'View Schedule';
  static const String events = 'Event Schedule';
  static const String buyTicket = 'Buy Ticket';
  static const String buyTicketSubtitle = 'Secure your event access';
  static const String purchaseNow = 'Purchase Now';
  static const String bookHotel = 'Book Hotel';
  static const String bookHotelSubtitle = 'Stay near the venue';
  static const String viewOptions = 'View Options';
  static const String eventSpeakers = 'Event Speakers';
  static const String viewAllSpeakers = 'View All Speakers';
  static const String featuredSpeaker = 'Featured Speaker';
  static const String drMayaChen = 'Dr. Maya Chen';
  static const String keynote = 'Keynote';
  static const String workshop = 'Workshop';
  static const String workshopSession = 'Workshop Session';
  static const String leadershipSession = 'Leadership Session';
  static const String drHenryCole = 'Dr. Henry Cole';
  static const String jamesRivera = 'James Rivera';
  static const String scheduleNine = '9:00';
  static const String scheduleEleven = '11:00';
  static const String am = 'AM';
  static const String viewSessionSchedule = 'View Event';
  static const String latestUpdate = 'Latest Update';
  static const String updateTime = '2m ago';
  static const String updateTitle = 'Reach Update';
  static const String updateBody =
      'Please arrive 30 minutes before check-in to ensure a smooth and timely process.';
  static const String stayConnected = 'Stay Connected After The Event';
  static const String stayConnectedBody =
      'Chat with event attendees within your cohort.';
  static const String navHome = 'Home';
  static const String navSchedule = 'Schedule';
  static const String navCommunity = 'Community';
  static const String navUpdates = 'Updates';
  static const String navProfile = 'Profile';
  static const String Updates = 'View All Updates';
  static const String demoState = 'Demo';
  static const String newUser = 'New User';
  static const String existingUser = 'Existing';
  static const String noUpcomingEvent = 'No Upcoming Event for you';
  static const String bookEvent = 'Book Event';
  static const String eventSchedule = 'Event Schedule';
  static const String featuredEvent = 'Featured Event';
  static const String sharedSession = 'Shared';
  static const String videoLoadFailed = 'This video could not be loaded.';
  static const String documentLoadFailed = 'This document could not be loaded.';
  static const String openInBrowser = 'Open in browser';
  static const String openDocument = 'Open document';
  static const String pagesSuffix = 'pages';
  static const String noFileYet = 'No file has been attached to this item yet.';
  static const String techSummitGlobal = 'TechSummit Global 2025';
  static const String techSummitDescription =
      'An inspiring exploration of where artificial intelligence is headed,covering breakthroughs in reasoning, autonomy, and human machine teaming.';
  static const String mainSeminarHall = 'Main Seminar Hall';
  static const String juneDates = 'June 25-27';
  static const String peopleJoined = 'People are joined';
  static const String viewAllSpeakersShort = 'View All Speakers';
  static const String day1 = 'Day 1';
  static const String day2 = 'Day 2';
  static const String day3 = 'Day 3';
  static const String coFounder = 'Co-Founder, TechSummit';
  static const String Building =
      'Building Emotional Strength in Modern Leadership';
  static const String speakers = 'Speakers';
  static const String allSpeakers = 'All Speakers';
  static const String searchSpeaker = 'Search speaker';
  static const String viewProfile = 'View Profile';
  static const String viewEventSchedule = 'View Event Schedule';
  static const String viewAllSessions = 'View All Sessions';
  static const String hideSpeaker = 'Hide Speaker';
  static const String report = 'Report';
  static const String day1Short = '10:00 AM - Day 1';
  static const String chiefAiOfficer = 'Chief AI Officer, Nexus';
  static const String productDirectorGoogle = 'Product Director, Google';
  static const String uxResearcher = 'UX Researcher & Speaker';
  static const String startupFounder = 'Startup Founder & Investor';
  static const String emotionalGrowth = 'Emotional Growth';
  static const String innovation = 'Innovation';
  static const String humanCentered = 'Human-Centered Design';
  static const String growthMindset = 'Growth Mindset';
  static const String aiResearchLead = 'AI Research Lead, FutureWorks';
  static const String systemsArchitect = 'Systems Architect, NovaStack';
  static const String notifications = 'Notification';
  static const String all = 'All';
  static const String unread = 'Unread';
  static const String today = 'Today';
  static const String yesterday = 'Yesterday';
  static const String accessApproved = 'Access Approved';
  static const String accessApprovedBody =
      'Your access code has been verified successfully. Welcome to your creator community.';
  static const String newEventUpdate = 'New Event Update';
  static const String newEventUpdateBody =
      'A new announcement has been posted. Check the latest event details.';
  static const String sessionReminder = 'Session Reminder';
  static const String sessionReminderBody =
      'Your selected session starts in 30 minutes. Be ready to join on time.';
  static const String newCommunityMessage = 'New Community Message';
  static const String newCommunityMessageBody =
      'Someone has posted a new message to your community channel.';
  static const String ticketConfirmed = 'Ticket Confirmed';
  static const String ticketConfirmedBody =
      'Your ticket purchase has been completed successfully.';
  static const String hotelBookingAvailable = 'Hotel Booking Available';
  static const String hotelBookingAvailableBody =
      'Recommended hotel booking options are now available for your event dates.';
  static const String speakerUpdate = 'Speaker Update';
  static const String speakerUpdateBody =
      'A speaker profile has been updated with new session information.';
  static const String subscriberReminder = 'Subscription Reminder';
  static const String subscriberReminderBody =
      'Your subscription will expire soon. Renew to continue premium access.';
  static const String cohortAnnouncement = 'Cohort Announcement';
  static const String cohortAnnouncementBody =
      'A new announcement has been shared for your cohort.';
  static const String scheduleChanged = 'Schedule Changed';
  static const String scheduleChangedBody =
      'The event schedule has been updated. Please review the latest agenda.';
  static const String sessionDetail = 'Session Detail';
  static const String speakerDetail = 'Speaker Detail';
  static const String buildingEmotionalStrength =
      'Building Emotional Strength in Modern Leadership';
  static const String hallLevelTwo = 'Main Hall · Level 2';
  static const String sessionTimeRange = '10:00 AM - 11:00 AM';
  static const String aboutThisSession = 'About this session';
  static const String aboutTheSpeaker = 'About the Speaker';
  static const String addToFavorite = 'Add To Favorite';
  static const String setReminder = 'Set Reminder';
  static const String linkedin = 'LinkedIn';
  static const String xTwitter = 'Twitter';
  static const String yearsExperience = 'Years experience';
  static const String countries = 'Countries';
  static const String category = 'Category';
  static const String bio = 'Bio';
  static const String topics = 'Topics';
  static const String sessionsLabel = 'Sessions';
  static const String sessionBioOne =
      'In this keynote, Sarah explores the intersection of emotional intelligence and modern leadership challenges. Attendees will learn practical frameworks for managing stress, building resilient teams, and communicating with empathy under pressure.';
  static const String sessionBioTwo =
      'Attendees will learn practical frameworks for managing stress, building resilient teams, and communicating with empathy under pressure.';
  static const String speakerBio =
      'Dr. Maya Chen is a pioneering researcher in human-computer interaction and AI ethics with over 15 years shaping enterprise AI strategy. She has published 40+ peer-reviewed papers and advises the UN on responsible AI policy.';
  static const String stayconnected =
      'Continue community access with subscription';
  static const String yourCommunity = 'Your Community';
  static const String communitySubtitle = 'Stay connected with your Community';
  static const String mensCommunity = 'Men\'s Community';
  static const String womensCommunity = 'Women\'s Community';
  static const String membersCount = '248 Members';
  static const String establishedDate = 'Est. Jan 2025';
  static const String mainChannels = 'Main Channels';
  static const String subGroups = 'Sub Groups';
  static const String announcements = '#Announcements';
  static const String announcementsBody = 'Welcome to Week 8!';
  static const String generalChannel = '#general';
  static const String generalBody = 'Anyone joining today\'s call?';
  static const String resources = '#resources';
  static const String resourcesBody = 'New reading added';
  static const String womensCircle = '#women\'s circle';
  static const String womensCircleBody = 'Fatima: so true';
  static const String womensGroup = '#Women\'s group';
  static const String womensGroupBody = 'See everyone Thursday';
  static const String mensCircle = '#men\'s circle';
  static const String mensCircleBody = 'Malik: so true';
  static const String mensGroup = '#Men\'s group';
  static const String mensGroupBody = 'See everyone Thursday';
  static const String fitnessCrew = '#fitness crew';
  static const String fitnessCrewBody = '7am run - who\'s in?';
  static const String artsCrafts = '#arts & crafts';
  static const String artsCraftsBody = 'Gallery night is Friday!';
  static const String communityOnline = '248 members · 64 online';
  static const String messageHint = 'Message # general...';
  static const String ready = 'Ready';
  static const String yesLastWeek =
      'Yes! Last week\'s was incredible. Can\'t believe how much I\'ve grown';
  static const String joiningCall =
      'Anyone joining the 9am call? I\'ll bring tea';
  static const String thereNow = 'I\'ll be there! Logging on now 🙌';
  static const String goodMorningSession =
      'Good morning everyone! 🎉 Ready for today\'s session?';
  static const String johnDoe = 'John Doe';
  static const String jamesT = 'James T.';
  static const String nuhaS = 'Nuha S.';
  static const String reactionHeart = '7';
  static const String reactionSpark = '5';
  static const String reactionHands = '6';
  static const String groupDetail = 'Group Detail';
  static const String createdBy = 'Created by Thomas Brown on 3/12/25';
  static const String searchMembers = 'Search Members';
  static const String adminsModerators = 'Admins & Moderators';
  static const String onlineCount = 'Online - 62';
  static const String communityLead = 'Community Lead';
  static const String moderator = 'Moderator';
  static const String sectionView3 = 'Section View 3';
  static const String sectionView5 = 'Section View 5';
  static const String sectionView6 = 'Section View 6';
  static const String sarahRahman = 'Sarah Rahman';
  static const String mikeHassan = 'Mike Hassan';
  static const String amiraKhalil = 'Amira Khalil';
  static const String jacobTorres = 'James Torres';
  static const String nuhaSaeid = 'Nuha Saeid';
  static const String fatimaAlAmin = 'Fatima Al-Amin';
  static const String sarahRahmanAlt = 'Sarah Rahman';
  static const String mikeHassanAlt = 'Mike Hassan';
  static const String viewMoreMembers = 'View More (55)';
  static const String addMembers = 'Add Members';
  static const String changeName = 'Change Name';
  static const String newCommunity = 'New Community';
  static const String pinned = 'Pinned';
  static const String readAll = 'Read All';
  static const String blocked = 'Blocked';
  static const String communityInfo = 'Community Info';
  static const String search = 'Search';
  static const String muteNotifications = 'Mute Notifications';
  static const String exitGroup = 'Exit Group';
  static const String allUpdates = 'All Updates';
  static const String sectionWave = 'Section 2025 · Wave 3';
  static const String logistics = 'Logistics';
  static const String announcementsTab = 'Announcements';
  static const String logisticsUpdateTitle =
      'Venue change for Thursday\'s session';
  static const String logisticsUpdateBody =
      'The Week 8 gathering has moved to Community Hall B on the 3rd floor. Please note updated parking info.';
  static const String logisticsSpeaker = 'Mick Stone';
  static const String announcementUpdateTitle =
      'Week 8 reflection prompts are live';
  static const String announcementUpdateBody =
      'This week we explore boundaries and identity. Your prompts have been added to the resource hub...';
  static const String announcementSpeaker = 'Ben Thomson';
  static const String scheduleUpdateTitle = 'Call time shifted to 7:30pm';
  static const String scheduleUpdateBody =
      'Due to facilitator availability, Wednesday\'s call starts 30 minutes later than usual...';
  static const String readMore = 'Read More';
  static const String update = 'Update';
  static const String updatedDetails = 'Updated Details';
  static const String dateLabel = 'Date';
  static const String timeLabel = 'Time';
  static const String venueLabel = 'Venue';
  static const String parkingLabel = 'Parking';
  static const String thursdayApr3 = 'Thursday, Apr 3';
  static const String updateDetailTime = '7:00 PM - 9:00 PM';
  static const String updateDetailVenue = 'Community Hall B, Floor 3';
  static const String parkingValue = 'Use Bay C — free after 6pm';
  static const String logisticsDetailIntro =
      'Hi everyone, just a quick heads up — Thursday\'s Week 8 gathering has moved to Community Hall B, located on the 3rd floor of the main building.';
  static const String logisticsDetailOutro =
      'The original Hall A will be unavailable due to a scheduled maintenance. All other session details remain unchanged. Please share with anyone who may have missed this update.\n\nSee you all Thursday';
  static const String communityLeadShort = 'Community Lead';
  static const String addToCalendar = 'Add To Calendar';
  static const String share = 'Share';
  static const String delete = 'Delete';
  static const String ticketPurchase = 'Ticket Purchase';
  static const String chooseATicket = 'Choose a Ticket';
  static const String ticketPurchaseSubtitle =
      'Select Your Pass and buy your suitable ticket to move forward';
  static const String generalTicket = 'General Ticket';
  static const String generalTicketAvailability = 'Available . 124 left';
  static const String generalTicketPrice = '\$49';
  static const String generalTicketDescription =
      'Get full access to the event with our General Ticket. Perfect for attendees who want to experience....';
  static const String vipTicket = 'VIP Ticket';
  static const String vipTicketAvailability = 'Limited . 12 left';
  static const String vipTicketPrice = '\$49';
  static const String vipTicketDescription =
      'Elevate your experience with VIP access. Enjoy premium seating, exclusive networking opportuniti...';
  static const String groupTicket = 'Group Ticket';
  static const String groupTicketAvailability = 'Available . 124 left';
  static const String groupTicketPrice = '\$249';
  static const String groupTicketDescription =
      'Bring your team along! The Group Ticket offers great value for teams of up to 5 people with reserved...';
  static const String ticketDetail = 'Ticket Detail';
  static const String generalAdmission = 'General Admission';
  static const String generalTicketDetailDescription =
      'Get full access to the event with our General Ticket. Perfect for attendees who want to experience all the core sessions and connect with fellow participants.';
  static const String ticketHolder = 'Ticket Holder';
  static const String ticketHolderName = 'Sarah Johnson';
  static const String ticketDate = 'June 25, 2025';
  static const String ticketTime = '9:00 AM - 6:00 PM';
  static const String ticketVenue = 'Main Seminar Hall';
  static const String ticketIncludes = 'What\'s included';
  static const String allKeynoteSessions = 'All keynote sessions';
  static const String workshopParticipation = 'Workshop participation';
  static const String digitalSwagBag = 'Digital swag bag';
  static const String eventAppAccess = 'Event app access';
  static const String certificateOfAttendance = 'Certificate of attendance';
  static const String importantNotes = 'Important Notes';
  static const String importantNoteOne =
      'Doors open 30 minutes before first session';
  static const String importantNoteTwo =
      'Lunch is not included — food vendors on-site';
  static const String termsConditions = 'Terms & Conditions';
  static const String termsConditionOne =
      'Non-refundable within 48 hours of event';
  static const String termsConditionTwo = 'Valid for single attendee only';
  static const String termsConditionThree = 'Must present valid ID at entry';
  static const String ticketUnit = '/ticket';
  static const String purchaseTicket = 'Purchase Ticket';
  static const String continueToPayment = 'Continue to Payment';
  static const String continueToPaymentBody =
      'You will be redirected outside the app to complete your purchase securely.';
  static const String cancel = 'Cancel';
  static const String checkingPaymentStatus = 'Checking payment status';
  static const String checkingPaymentStatusBody =
      'Please wait while we confirm your purchase.';
  static const String ticketPurchaseConfirmed = 'Ticket Purchase\nConfirmed';
  static const String ticketPurchaseConfirmedBody =
      'Your ticket has been successfully secured.';
  static const String viewEventDetails = 'View Event Details';
  static const String purchaseFailedTitle = 'Purchase Failed';
  static const String purchaseFailedBody =
      'Your ticket could not be confirmed.';
  static const String tryAgain = 'Try Again';
  static const String support = 'Support';
  static const String profile = 'Profile';
  static const String profileName = 'Brooklyn Simmons';
  static const String profileEmail = 'June 2026 Cohort';
  static const String profilePhone = '+1 234 567 890';
  static const String myTickets = 'My Tickets';
  static const String privateEventTitle = 'Private Event 2026';
  static const String privateEventDate = 'June 25 – June 27';
  static const String confirmed = 'Confirmed';
  static const String ticketReferenceLabel = 'Reference ID';
  static const String referenceId = 'Reference ID';
  static const String ticketReferenceValue = 'TXN-45821';
  static const String ticketDetails = 'Ticket Details';
  static const String purchaseDate = 'Purchase date';
  static const String accessMethod = 'Access method';
  static const String externalLink = 'Purchased via external link';
  static const String reminder = 'Reminder';
  static const String ticketReminderBody =
      'Bring your confirmation details on event day.';
  static const String subscription = 'Subscription';
  static const String currentPlan = 'CURRENT PLAN';
  static const String premium = 'Premium';
  static const String fullAccessFeatures = 'Full access· All features';
  static const String subscriptionPrice = '\$54.00';
  static const String perMonthLabel = 'Per Month';
  static const String renewsOn = 'Renews on';
  static const String subscriptionRenewDate = 'April 14, 2026';
  static const String trialDaysLeft = 'Trial days left';
  static const String sevenDays = '7 Days';
  static const String membershipBenefits = 'Membership Benefits';
  static const String benefitPrivateCommunity =
      'Continued private community access';
  static const String benefitCohortDiscussions =
      'Cohort discussions and announcements';
  static const String benefitFutureUpdates = 'Future event updates';
  static const String benefitPremiumEngagement =
      'Premium post-event engagement';
  static const String paymentDetails = 'Payment Details';
  static const String paymentMethod = 'Payment method';
  static const String externalPaymentLink = 'External payment link';
  static const String lastRenewal = 'Last renewal';
  static const String lastRenewalDate = 'June 1, 2026';
  static const String subscriptionReferenceId = 'SUB-2026-1458';
  static const String changePlan = 'Change Plan';
  static const String renewPlan = 'Renew Plan';
  // Real subscription-status labels (Profile → Subscription).
  static const String expiresOn = 'Expires on';
  static const String lifetimeAccessLabel = 'Access';
  static const String activeLabel = 'Active';
  static const String trialLabel = 'Trial';
  static const String cancelledLabel = 'Cancelling';
  static const String lifetimeAccessValue = 'Lifetime';
  static const String manageSubscription = 'Manage';
  static const String manageUnavailable =
      'Subscription management is not available for this purchase.';
  static const String noSubscriptionTitle = 'No active subscription';
  static const String noSubscriptionBody =
      'You don\'t have a subscription yet. Unlock premium to access the full '
      'content library and community.';
  static const String statusLabel = 'Status';
  static const String bookedSessions = 'Booked Sessions';
  static const String bookedHotels = 'Booked Hotels';
  static const String notificationsSetting = 'Notification Settings';
  static const String darkMode = 'Dark Mode';
  static const String privacyPolicy = 'Legal & Policies';
  static const String helpSupport = 'Help & Support';
  static const String quickHelp = 'QUICK HELP';
  static const String contactUs = 'CONTACT US';
  static const String accessCodeHelp = 'Access Code Help';
  static const String enteringValidating = 'Entering & Validating';
  static const String ticketSupport = 'Ticket Support';
  static const String purchaseConfirmation = 'Purchase & Confirmation';
  static const String hotelBookingHelp = 'Hotel Booking Help';
  static const String reservationLinks = 'Reservation & links';
  static const String subscriptionSupport = 'Subscription Support';
  static const String paymentRenewal = 'payment & renewal';
  static const String liveChat = 'Live chat';
  static const String liveChatSubtitle = 'Typically replies in 2 min';
  static const String emailSupport = 'Email support';
  static const String supportEmail = 'become@theex.community';
  static const String faq = 'FAQ';
  static const String browseCommonQuestions = 'Browse common questions';
  static const String reportIssue = 'Report an issue';
  static const String reportIssueSubtitle =
      'Something broken? Let us know immediately.';
  static const String logout = 'Logout';
  static const String logoutQuestion = 'Are you sure you want to logout?';
  static const String yes = 'Yes';
  static const String no = 'No';
  static const String notificationSettings = 'Notification settings';
  static const String eventNotifications = 'Event Notifications';
  static const String eventUpdates = 'Event Updates';
  static const String eventUpdatesDescription =
      'Receive schedule updates, speaker changes, and important event announcements';
  static const String communityNotifications = 'Community Notifications';
  static const String communityActivity = 'Community Activity';
  static const String communityActivityDescription =
      'Get notified about new messages and cohort announcements';
  static const String bookingNotifications = 'Booking Notifications';
  static const String ticketHotelUpdates = 'Ticket & Hotel Updates';
  static const String ticketHotelUpdatesDescription =
      'Receive purchase confirmations and booking-related alerts';
  static const String subscriptionNotifications = 'Subscription Notifications';
  static const String subscriptionReminders = 'Subscription Reminders';
  static const String subscriptionRemindersDescription =
      'Get notified about renewals and payment status';
  static const String deliveryPreferences = 'Delivery Preferences';
  static const String pushNotifications = 'Push Notifications';
  static const String pushNotificationsDescription =
      'Receive alerts directly on your device';
  static const String legalTerms = 'Terms';
  static const String changesToServiceTerms =
      'Changes to the Service and/or Terms';
  static const String legalTermsBodyOne =
      'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Eget ornare quam vel facilisis feugiat amet sagittis arcu, tortor. Sapien, consequat ultrices morbi orci semper sit nulla. Leo auctor ut etiam est, et aliquet ut vivamus. Odio vulputate est id tincidunt fames.';
  static const String legalTermsBodyTwo =
      'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Eget ornare quam vel facilisis feugiat amet sagittis arcu, tortor. Sapien, consequat ultrices morbi orci semper sit nulla. Leo auctor ut etiam est, et aliquet ut vivamus. Odio vulputate est id tincidunt fames.';
  static const String legalTermsBodyThree =
      'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Eget ornare quam vel facilisis feugiat amet sagittis arcu, tortor. Sapien, consequat ultrices morbi orci semper sit nulla. Leo auctor ut etiam est, et aliquet ut vivamus. Odio vulputate est id tincidunt fames.';
  static const String legalTermsBodyFour =
      'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Eget ornare quam vel facilisis feugiat amet sagittis arcu, tortor. Sapien, consequat ultrices morbi orci semper sit nulla. Leo auctor ut etiam est, et aliquet ut vivamus. Odio vulputate est id tincidunt fames.';
  static const String editProfile = 'Edit Profile';
  static const String savedSessions = 'Saved Sessions';
  static const String noSavedSessions = 'No saved sessions yet';
  static const String noSavedSessionsBody =
      'Tap the heart on a session in the Schedule and it will be saved here.';
  static const String savedHotels = 'Saved Hotels';
  static const String theGrandAlcott = 'The Grand Alcott';
  static const String amberResidences = 'Amber Residences';
  static const String fullName = 'Full Name';
  static const String email = 'Email';
  static const String phoneNumber = 'Phone Number';
  static const String saveChanges = 'Save Changes';
  static const String profileFullNameValue = 'Guohua';
  static const String profileEmailValue = 'user@gmail.com';
  static const String profilePhoneValue = '+19003430';
  static const String hotelBooking = 'Hotel Booking';
  static const String chooseHotel = 'Choose Hotel';
  static const String hotelBookingSubtitle =
      'Recommended stays near the venue for your event dates';
  static const String serenHotel = 'Serenity Suites';
  static const String novaSuites = 'Nova Suites';
  static const String hotelDistanceOne = 'Near venue';
  static const String hotelDistanceTwo = '0.8 mi from venue';
  static const String hotelPriceOne = '\$49';
  static const String hotelPriceTwo = '\$149/night';
  static const String hotelRatingOne = '4.9';
  static const String hotelRatingTwo = '4.7';
  static const String hotelAmenityWifi = '5 min';
  static const String hotelAmenityBreakfast = '3 bed';
  static const String hotelAmenityShuttle = '3 bathroom';
  static const String bookNow = 'Book Now';
  static const String bookingInstructions = 'Booking Instructions';
  static const String contactSupport = 'Contact Support';
  static const String continueToBooking = 'Continue to Booking';
  static const String continueToBookingBody =
      'You will be redirected outside the app to complete your hotel reservation.';
  static const String checkingBookingStatus = 'Checking payment status';
  static const String checkingBookingStatusBody =
      'Please wait while we confirm your booking.';
  static const String hotelBookingConfirmed = 'Hotel Booking\nConfirmed';
  static const String hotelBookingConfirmedBody =
      'Your Hotel has been successfully Booked.';
  static const String bookingFailedTitle = 'Booking Failed';
  static const String bookingFailedBody =
      'Your Booking could not be confirmed.';
  static const String hotelDetails = 'Hotel Details';
  static const String detail = 'Detail';
  static const String theAstonVillaHotel = 'The Aston Vill Hotel';
  static const String viewOnMap = 'View on Map';
  static const String shareHotel = 'Share Hotel';
  static const String nearVenue = 'Near venue';
  static const String commonFacilities = 'Common Facilities';
  static const String ac = 'Ac';
  static const String restaurant = 'Restaurant';
  static const String swimmingPool = 'Swimming\nPool';
  static const String frontDesk = '24-Hours\nFront Desk';
  static const String description = 'Description';
  static const String aboutThisHotel = 'About this hotel';
  static const String hotelDetailBody =
      'The ideal place for those looking for a luxurious and tranquil holiday experience with stunning sea views and a range of premium amenities.';
  static const String readMoreText = 'Read More';
  static const String location = 'Location';
  static const String openMap = 'Open Map';
  static const String hotelAddress = '9175 Chestnut Street,Rome, NY 13440';
  static const String hotelCheckIn = 'Check-in';
  static const String hotelCheckOut = 'Check-out';
  static const String hotelCheckInValue = 'June 24';
  static const String hotelCheckOutValue = 'June 28';
  static const String reserveRoom = 'Reserve Room';
  static const String startingFrom = 'Starting from';
  static const String threeNights = '3 nights';
  static const String totalPrice = '\$360 total';

  // ---- Hotel & ticket booking (Firebase-driven) --------------------------
  static const String ticket = 'Ticket';
  static const String hotel = 'Hotel';
  static const String tickets = 'Tickets';
  static const String hotels = 'Hotels';
  static const String ticketUnavailable =
      'This ticket is not available right now.';
  static const String hotelUnavailable =
      'This hotel is not available right now.';
  static const String reviewSelection = 'Review Selection';
  static const String reviewStay = 'Review Your Stay';
  static const String externalRedirectNote =
      'You\'ll be taken to the provider\'s site to complete this securely. '
      'Payment is handled there, not in the app.';
  static const String couldNotOpenPurchase =
      'Could not open the purchase page. Please try again.';
  static const String couldNotOpenBooking =
      'Could not open the booking page. Please try again.';
  static const String couldNotOpenLink = 'Could not open the link.';
  static const String eventUnavailable = 'Event details are unavailable.';
  static const String total = 'Total';
  static const String night = 'night';
  static const String nights = 'nights';
  static const String perNight = '/ night';
  static const String retry = 'Retry';
  static const String bookingLoadError =
      'Something went wrong loading this. Please try again.';
  static const String noHotelsAvailable = 'No hotels available yet.';
  static const String noTicketsAvailable = 'No tickets available yet.';
  static const String soldOutLabel = 'Sold Out';
  static const String priceUnavailable = 'Price unavailable';
  static const String facilities = 'Facilities';
  static const String address = 'Address';
  static const String whatsIncluded = 'What\'s Included';
  static const String dateAndTime = 'Date & Time';
  static const String checkIn = 'Check-in';
  static const String checkOut = 'Checkout';
  static const String locationLabel = 'Location';
  static const String eventPinLabel = 'Event';
  static const String hotelPinLabel = 'Hotel';
  static const String openInGoogleMaps = 'Open in Google Maps';
  static const String bedsLabel = 'Beds';
  static const String bathroomsLabel = 'Baths';
  static const String viewTickets = 'View tickets';
  static const String viewHotels = 'View hotels';

  // Account deletion (App Store Guideline 5.1.1(v)).
  static const String deleteAccount = 'Delete Account';
  static const String deleteAccountTitle = 'Delete your account?';
  static const String deleteAccountBody =
      'This permanently deletes your account, your profile and your saved '
      'sessions and content. It cannot be undone.\n\nAn active subscription is '
      'billed by the App Store and is not cancelled by deleting your account — '
      'cancel it separately from Cancel Subscription.';
  static const String deleteAccountConfirmPassword =
      'Enter your password to confirm.';
  static const String deleteAccountPasswordHint = 'Password';
  static const String deleteAccountConfirm = 'Delete Account';
  static const String deleteAccountWrongPassword =
      'That password is not correct.';
  static const String deleteAccountFailed =
      'Could not delete your account. Please try again.';
  static const String deleteAccountDone = 'Your account has been deleted.';

  // Community safety (App Store Guideline 1.2 / Play UGC policy).
  static const String messageActions = 'Message';
  static const String pinMessage = 'Pin message';
  static const String unpinMessage = 'Unpin message';
  static const String reportMessage = 'Report message';
  static const String blockMember = 'Block member';
  static const String unblockMember = 'Unblock';
  static const String reportTitle = 'Report this message?';
  static const String reportBody =
      'The community team reviews every report, usually within 24 hours, and '
      'removes anything that breaks the community guidelines.';
  static const String reportReasonHint = 'What is wrong with it? (optional)';
  static const String reportSubmit = 'Send report';
  static const String reportThanks =
      'Report sent. The community team will review it.';
  static const String blockTitle = 'Block this member?';
  static const String blockBody =
      'You will stop seeing their messages in every channel. You can undo this '
      'from Your Community, under Blocked.';
  static const String blockConfirm = 'Block';
  static const String blockedDone =
      'Member blocked. Their messages are hidden.';
  static const String unblockedDone = 'Member unblocked.';
  static const String blockedMembers = 'Blocked members';
  static const String messageBlockedByFilter =
      'That message looks like it breaks the community guidelines, so it was '
      'not sent. Please reword it.';
  static const String done = 'Done';
}
