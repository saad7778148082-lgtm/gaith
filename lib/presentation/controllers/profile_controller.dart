import 'package:gaith/presentation/controllers/auth_controller.dart';
import 'package:get/get.dart';
import 'package:gaith/data/local/database_helper.dart';

class ProfileController extends GetxController {
  final DatabaseHelper _databaseHelper = Get.find();
  var cvItems = [].obs;
  var userProfile = {}.obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadUserData();
  }

  Future<void> loadUserData() async {
    isLoading.value = true;
    var user = Get.find<AuthController>().user;
    if (user != null) {
      // تحميل بيانات المستخدم المحلية
      var localUser = await _databaseHelper.getUserProfile(user.uid);
      if (localUser != null) {
        userProfile.value = localUser;
      } else {
        // إذا لم توجد بيانات محلية، استخدم بيانات Firebase
        userProfile.value = {
          'id': user.uid,
          'name': user.displayName ?? '',
          'email': user.email ?? '',
          'age': 0,
          'phone': '',
          'address': '',
          'about': '',
        };
      }

      // تحميل السيرة الذاتية
      var items = await _databaseHelper.getCVItems(user.uid);
      cvItems.assignAll(items);
    }
    isLoading.value = false;
  }

  Future<void> saveProfile(Map<String, dynamic> profile) async {
    try {
      await _databaseHelper.saveUserProfile(profile);
      userProfile.value = profile;
      Get.snackbar('نجاح', 'تم حفظ البيانات بنجاح');
    } catch (e) {
      Get.snackbar('خطأ', 'حدث خطأ في حفظ البيانات');
    }
  }

  Future<void> addCVItem(Map<String, dynamic> item) async {
    try {
      var user = Get.find<AuthController>().user;
      item['userId'] = user!.uid;
      await _databaseHelper.insertCV(item);
      await loadUserData();
      Get.snackbar('نجاح', 'تمت الإضافة بنجاح');
    } catch (e) {
      Get.snackbar('خطأ', 'حدث خطأ في الإضافة');
    }
  }

  Future<void> updateCVItem(int id, Map<String, dynamic> item) async {
    try {
      await _databaseHelper.updateCVItem(id, item);
      await loadUserData();
      Get.snackbar('نجاح', 'تم التحديث بنجاح');
    } catch (e) {
      Get.snackbar('خطأ', 'حدث خطأ في التحديث');
    }
  }

  Future<void> deleteCVItem(int id) async {
    try {
      await _databaseHelper.deleteCVItem(id);
      await loadUserData();
      Get.snackbar('نجاح', 'تم الحذف بنجاح');
    } catch (e) {
      Get.snackbar('خطأ', 'حدث خطأ في الحذف');
    }
  }
}