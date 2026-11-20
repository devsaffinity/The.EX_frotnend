import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/constants/app_theme.dart';
import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/storage_service.dart';
import 'package:gathera/firebase_options.dart';
import 'package:gathera/routes/app_pages.dart';
import 'package:gathera/services/purchase_service.dart';
import 'package:gathera/services/session_guard_service.dart';
import 'package:gathera/services/theme_service.dart';
import 'package:get_storage/get_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await GetStorage.init();
  Get.put<ThemeService>(ThemeService(), permanent: true);
  Get.put<FirestoreService>(FirestoreService(), permanent: true);
  Get.put<StorageService>(StorageService(), permanent: true);
  Get.put<SessionGuardService>(SessionGuardService(), permanent: true);
  await Get.putAsync<PurchaseService>(
    () => PurchaseService().init(),
    permanent: true,
  );
  runApp(const GatheraApp());
}

class GatheraApp extends StatelessWidget {
  const GatheraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      // Restored from storage, so the last choice survives a relaunch.
      themeMode: ThemeService.to.isDark.value
          ? ThemeMode.dark
          : ThemeMode.light,
      builder: (BuildContext context, Widget? child) {
        final bool dark = Theme.of(context).brightness == Brightness.dark;
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: dark ? Brightness.light : Brightness.dark,
            statusBarBrightness: dark ? Brightness.dark : Brightness.light,
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
