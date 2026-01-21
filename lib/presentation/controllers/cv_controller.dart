import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CVController extends GetxController {
  // البيانات الأساسية (غير قابلة للتعديل)
  final String name = 'غيث علي';
  final String gender = 'ذكر';
  final String birthDate = '1/1/2002';
  final String maritalStatus = 'أعزب';
  final String socialMedia = 'متوفر';
  final String jobTitle = 'student';

  // البيانات القابلة للتعديل
  var phone = '777065407'.obs;
  var email = 'gaith.momka.com'.obs;

  // الخبرات
  final experiences = [
    {'position': 'مابش', 'company': '', 'period': ''},
  ].obs;

  // التعليم
  final educations = [
    {
      'institution': 'كلية الخوارزمي',
      'degree': 'دبلوم في الامن السيبراني',
      'period': '2022 - 2025'
    },
  ].obs;

  // المهارات
  final skills = [
    'تصميم المواقع',
    'برمجة التطبيقات',
    'Python',
    'Java',
    'C++',
  ].obs;

  // دالة تحديث الهاتف
  void updatePhone(String newPhone) {
    if (newPhone.isNotEmpty) {
      phone.value = newPhone;
      Get.snackbar('نجاح', 'تم تحديث رقم الهاتف');
    }
  }

  // دالة تحديث البريد الإلكتروني
  void updateEmail(String newEmail) {
    if (newEmail.isNotEmpty && newEmail.contains('@')) {
      email.value = newEmail;
      Get.snackbar('نجاح', 'تم تحديث البريد الإلكتروني');
    } else {
      Get.snackbar('خطأ', 'يرجى إدخال بريد إلكتروني صحيح');
    }
  }

  // دالة تحرير الحقول (تظهر dialog)
  void editField(String fieldName, String currentValue) {
    final controller = TextEditingController(text: currentValue);

    Get.defaultDialog(
      title: 'تعديل $fieldName',
      content: Column(
        children: [
          TextField(
            controller: controller,
            decoration: InputDecoration(
              labelText: fieldName,
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child: Text('إلغاء'),
        ),
        TextButton(
          onPressed: () {
            if (controller.text.isNotEmpty) {
              if (fieldName == 'الهاتف') {
                updatePhone(controller.text);
              } else if (fieldName == 'البريد الإلكتروني') {
                updateEmail(controller.text);
              }
              Get.back();
            }
          },
          child: Text('حفظ'),
        ),
      ],
    );
  }
}