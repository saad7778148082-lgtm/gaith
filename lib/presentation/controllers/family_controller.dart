import 'package:get/get.dart';
import 'package:gaith/data/local/database_helper.dart';
import 'package:gaith/data/models/family_member.dart';
import 'package:gaith/presentation/controllers/auth_controller.dart';

class FamilyController extends GetxController {
  final DatabaseHelper _databaseHelper = Get.find();
  final AuthController _authController = Get.find();

  var familyMembers = <FamilyMember>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadFamilyMembers();
  }

  Future<void> loadFamilyMembers() async {
    isLoading.value = true;

    try {
      final userId = _authController.user?.uid;
      if (userId != null) {
        final members = await _databaseHelper.getFamilyMembers(userId);
        familyMembers.assignAll(members);
      }
    } catch (e) {
      print('❌ خطأ في تحميل أفراد العائلة: $e');
      Get.snackbar('خطأ', 'تعذر تحميل بيانات العائلة');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addFamilyMember(FamilyMember member) async {
    try {
      final userId = _authController.user?.uid;
      if (userId == null) {
        Get.snackbar('خطأ', 'يجب تسجيل الدخول أولاً');
        return;
      }

      member.userId = userId;
      await _databaseHelper.insertFamilyMember(member);
      await loadFamilyMembers();
      Get.snackbar('نجاح', 'تمت إضافة ${member.name} بنجاح');
    } catch (e) {
      print('❌ خطأ في إضافة العضو: $e');
      Get.snackbar('خطأ', 'تعذر إضافة العضو');
    }
  }

  Future<void> updateFamilyMember(FamilyMember member) async {
    try {
      await _databaseHelper.updateFamilyMember(member);
      await loadFamilyMembers();
      Get.snackbar('نجاح', 'تم تحديث بيانات ${member.name}');
    } catch (e) {
      print('❌ خطأ في تحديث العضو: $e');
      Get.snackbar('خطأ', 'تعذر تحديث بيانات العضو');
    }
  }

  Future<void> deleteFamilyMember(int id) async {
    try {
      await _databaseHelper.deleteFamilyMember(id);
      await loadFamilyMembers();
      Get.snackbar('نجاح', 'تم حذف العضو بنجاح');
    } catch (e) {
      print('❌ خطأ في حذف العضو: $e');
      Get.snackbar('خطأ', 'تعذر حذف العضو');
    }
  }
}