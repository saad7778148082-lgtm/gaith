import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/profile_controller.dart';
import '../../controllers/auth_controller.dart';

class HomeView extends StatelessWidget {
  final ProfileController profileController = Get.find();
  final AuthController authController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('الرئيسية'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              authController.logout();
            },
          ),
        ],
      ),
      body: Obx(() {
        if (profileController.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        return ListView(
          padding: EdgeInsets.all(20),
          children: [
            // بطاقة المعلومات الشخصية
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'معلوماتي الشخصية',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 15),
                    ListTile(
                      leading: Icon(Icons.person),
                      title: Text('الاسم'),
                      subtitle: Text(profileController.userProfile['name'] ?? 'غير محدد'),
                    ),
                    ListTile(
                      leading: Icon(Icons.email),
                      title: Text('البريد الإلكتروني'),
                      subtitle: Text(profileController.userProfile['email'] ?? 'غير محدد'),
                    ),
                    ListTile(
                      leading: Icon(Icons.calendar_today),
                      title: Text('العمر'),
                      subtitle: Text('${profileController.userProfile['age'] ?? 0} سنة'),
                    ),
                    ListTile(
                      leading: Icon(Icons.phone),
                      title: Text('الهاتف'),
                      subtitle: Text(profileController.userProfile['phone'] ?? 'غير محدد'),
                    ),
                    ListTile(
                      leading: Icon(Icons.location_on),
                      title: Text('العنوان'),
                      subtitle: Text(profileController.userProfile['address'] ?? 'غير محدد'),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20),

            // أزرار التنقل
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Get.toNamed('/cv');
                      },
                      icon: Icon(Icons.work),
                      label: Text('السيرة الذاتية'),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Get.toNamed('/family');
                      },
                      icon: Icon(Icons.family_restroom),
                      label: Text('عائلتي'),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),

            // زر تعديل الملف الشخصي
            ElevatedButton(
              onPressed: () {
                Get.toNamed('/edit-cv');
              },
              child: Text('تعديل الملف الشخصي'),
            ),
          ],
        );
      }),
    );
  }
}