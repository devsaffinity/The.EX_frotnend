import 'dart:async';

import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/content_doc.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:get/get.dart';

class SavedContentController extends GetxController {
  final RxList<ContentDoc> items = <ContentDoc>[].obs;
  final RxBool isLoading = true.obs;
  StreamSubscription<List<ContentDoc>>? _sub;

  @override
  void onInit() {
    super.onInit();
    _sub = FirestoreService.to.savedContents().listen((List<ContentDoc> data) {
      items.assignAll(data);
      isLoading.value = false;
    }, onError: (Object _) => isLoading.value = false);
  }

  void openDetail(ContentDoc content) {
    Get.toNamed(AppRoutes.contentDetail, arguments: content);
  }

  @override
  void onClose() {
    _sub?.cancel();
    super.onClose();
  }
}
