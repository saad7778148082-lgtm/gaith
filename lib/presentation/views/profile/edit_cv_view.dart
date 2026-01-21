import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../presentation/controllers/profile_controller.dart';

class EditCvView extends StatelessWidget {
  final ProfileController controller = Get.find();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController aboutController = TextEditingController();

  @override
  void initState() {
    var profile = controller.userProfile;
    nameController.text = profile['name'] ?? '';
    ageController.text = profile['age']?.toString() ?? '';
    phoneController.text = profile['phone'] ?? '';
    addressController.text = profile['address'] ?? '';
    aboutController.text = profile['about'] ?? '';
  }

  @override
  Widget build(BuildContext context) {
    initState();

    return Scaffold(
      appBar: AppBar(
        title: Text('تعديل الملف الشخصي'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'الاسم',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 15),
            TextField(
              controller: ageController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'العمر',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 15),
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: 'الهاتف',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 15),
            TextField(
              controller: addressController,
              decoration: InputDecoration(
                labelText: 'العنوان',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 15),
            TextField(
              controller: aboutController,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: 'نبذة عني',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                int? age = int.tryParse(ageController.text);
                controller.saveProfile({
                  'id': controller.userProfile['id'],
                  'name': nameController.text,
                  'age': age ?? 0,
                  'email': controller.userProfile['email'],
                  'phone': phoneController.text,
                  'address': addressController.text,
                  'about': aboutController.text,
                });
                Get.back();
              },
              child: Text('حفظ التعديلات'),
            ),
          ],
        ),
      ),
    );
  }
}