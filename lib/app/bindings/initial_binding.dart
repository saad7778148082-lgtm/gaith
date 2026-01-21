import 'package:get/get.dart';
import 'package:gaith/data/local/database_helper.dart';
import 'package:gaith/presentation/controllers/auth_controller.dart';
import 'package:gaith/presentation/controllers/family_controller.dart';
import 'package:gaith/presentation/controllers/cv_controller.dart';
import 'package:gaith/presentation/controllers/profile_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    print('🔧 بدء تهيئة Bindings...');

    // قائمة بالـ Controllers مع معالجة الأخطاء
    final controllers = [
      _initController<DatabaseHelper>(() => DatabaseHelper()),
      _initController<AuthController>(() => AuthController()),
      _initController<CVController>(() => CVController()),
      _initController<FamilyController>(() => FamilyController()),
      _initController<ProfileController>(() => ProfileController()),
    ];

    // تهيئة جميع Controllers
    for (var init in controllers) {
      init();
    }

    print('✅ تم تهيئة جميع Bindings');
  }

  Function _initController<T>(T Function() builder) {
    return () {
      try {
        // التحقق أولاً إذا كان الـ Controller مسجلاً
        if (Get.isRegistered<T>()) {
          print('⚠️ $T مسجل بالفعل، تخطي...');
          return;
        }

        // إنشاء الـ Controller مع permanent: true
        Get.put(builder(), permanent: true);
        print('✅ $T تم تهيئته بنجاح');

      } catch (e) {
        print('❌ خطأ في تهيئة $T: $e');

        // محاولة بديلة
        try {
          Get.lazyPut(builder, fenix: true);
          print('✅ $T تم تهيئته باستخدام lazyPut');
        } catch (e2) {
          print('❌ فشل تهيئة $T تماماً: $e2');
        }
      }
    };
  }
}