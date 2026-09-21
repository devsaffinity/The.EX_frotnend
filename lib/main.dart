import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/storage_service.dart';
import 'package:gathera/firebase_options.dart';
import 'package:gathera/routes/app_pages.dart';
import 'package:gathera/services/purchase_service.dart';
import 'package:gathera/services/session_guard_service.dart';
import 'package:get_storage/get_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await GetStorage.init();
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
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: AppStrings.fontFamily,
        scaffoldBackgroundColor: AppColors.white,
        splashFactory: NoSplash.splashFactory,
        highlightColor: Colors.transparent,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          surface: AppColors.white,
        ),
      ),
    );
  }
}
