import 'package:flutter_test/flutter_test.dart';
import 'package:gathera/constants/app_theme.dart';
import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/app_user.dart';
import 'package:gathera/data/models/update_doc.dart';
import 'package:gathera/modules/community/community_controller.dart';
import 'package:gathera/modules/community/community_screen.dart';
import 'package:gathera/modules/group_detail/group_detail_controller.dart';
import 'package:gathera/services/community_path_service.dart';
import 'package:flutter/material.dart' show Size;
import 'package:gathera/modules/home/home_controller.dart';
import 'package:gathera/modules/legal_policies/legal_policies_controller.dart';
import 'package:gathera/modules/legal_policies/legal_policies_screen.dart';
import 'package:gathera/modules/my_tickets/my_tickets_controller.dart';
import 'package:gathera/modules/my_tickets/my_tickets_screen.dart';
import 'package:get/get.dart';

import 'proof/support/fake_firestore.dart';

AppUser _user(String name, String role) => AppUser.fromSnap(
  FakeSnap('uid-$name', <String, dynamic>{'name': name, 'role': role}),
);

class _UsersFs extends FakeFirestoreService {
  _UsersFs(this._users) : super('does-not-exist');
  final List<AppUser> _users;
  @override
  Stream<List<AppUser>> users() => Stream<List<AppUser>>.value(_users);
}

void main() {
  communityTests();
  tearDown(Get.reset);

  test('update author initials come from the name, not the stored default', () {
    final UpdateDoc shanique = UpdateDoc.fromSnap(
      FakeSnap('u1', <String, dynamic>{
        'authorName': 'Shanique Francis',
        'authorInitials': 'AA',
      }),
    );
    expect(shanique.authorInitials, 'SF');
    final UpdateDoc noName = UpdateDoc.fromSnap(
      FakeSnap('u2', <String, dynamic>{'authorInitials': 'EX'}),
    );
    expect(noName.authorInitials, 'EX');
  });

  test('group detail lists real users, with no made-up admins or counts', () async {
    Get.put<FirestoreService>(
      _UsersFs(<AppUser>[
        _user('Ada Lovelace', 'user'),
        _user('Grace Hopper', 'user'),
        _user('Pat Admin', 'admin'),
      ]),
    );
    final GroupDetailController c = GroupDetailController()..onInit();
    await Future<void>.delayed(Duration.zero);
    expect(c.onlineMembers.map((m) => m.name), <String>[
      'Ada Lovelace',
      'Grace Hopper',
    ]);
    expect(c.adminMembers.map((m) => m.name), <String>['Pat Admin']);
    final List<String> all = <String>[
      ...c.onlineMembers.map((m) => m.name),
      ...c.adminMembers.map((m) => m.name),
    ];
    expect(all, isNot(contains('Sarah Rahman')));
    expect(all, isNot(contains('Mike Hassan')));
  });

  test('group detail with no staff shows no admins section data', () async {
    Get.put<FirestoreService>(_UsersFs(<AppUser>[_user('Ada', 'user')]));
    final GroupDetailController c = GroupDetailController()..onInit();
    await Future<void>.delayed(Duration.zero);
    expect(c.adminMembers, isEmpty);
  });

  test('home greeting never says Sarah before the user loads', () {
    Get.put<FirestoreService>(_UsersFs(<AppUser>[]));
    final HomeController home = HomeController();
    expect(home.userName, 'Welcome');
    home.user.value = _user('Shanique Francis', 'user');
    expect(home.userName, 'Welcome Shanique');
  });

  testWidgets('My Tickets shows an empty state, not a demo ticket', (
    WidgetTester tester,
  ) async {
    Get.put(MyTicketsController());
    await tester.pumpWidget(
      GetMaterialApp(theme: AppTheme.light, home: const MyTicketsScreen()),
    );
    expect(find.text('No tickets yet'), findsOneWidget);
    expect(find.text('John Doe'), findsNothing);
    expect(find.text('View tickets'), findsOneWidget);
  });

  testWidgets('Legal & Policies shows the real Privacy Policy', (
    WidgetTester tester,
  ) async {
    Get.put(LegalPoliciesController());
    await tester.pumpWidget(
      GetMaterialApp(theme: AppTheme.light, home: const LegalPoliciesScreen()),
    );
    expect(find.text('Privacy Policy'), findsOneWidget);
    expect(
      find.text('Effective 29 September 2026 · Last updated 29 September 2026'),
      findsOneWidget,
    );
    expect(find.text('Who we are'), findsOneWidget);
    expect(find.text('Name and email address'), findsOneWidget);
    expect(find.textContaining('Lorem'), findsNothing);
    expect(find.textContaining('shanique.francis@gmail.com'), findsWidgets);
  });
}

void communityTests() {
  testWidgets('Community list: only real channels, no fake previews or count', (
    WidgetTester tester,
  ) async {
    CommunityPathService.selectPath(1);
    Get.put(CommunityController());
    tester.view.physicalSize = const Size(1170, 3200);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      GetMaterialApp(theme: AppTheme.light, home: const CommunityScreen()),
    );
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(find.text('#general'), findsOneWidget);
    expect(find.text('#fitness crew'), findsNothing);
    expect(find.text('#arts & crafts'), findsNothing);
    expect(find.textContaining('248'), findsNothing);
    expect(find.text('Welcome to Week 8!'), findsNothing);
  });
}
