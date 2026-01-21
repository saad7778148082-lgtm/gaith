import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gaith/presentation/controllers/cv_controller.dart';

class CVView extends StatelessWidget {
  final CVController controller = Get.put(CVController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('السيرة الذاتية'),
        centerTitle: true,
        backgroundColor: Colors.teal[700],
        elevation: 2,
        actions: [
          IconButton(
            icon: Icon(Icons.edit),
            tooltip: 'تعديل المعلومات',
            onPressed: () {
              _showEditOptions(context);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // العنوان الرئيسي
            _buildHeader(),
            SizedBox(height: 25),

            // قسم المعلومات الشخصية
            _buildPersonalInfo(),

            // قسم الخبرات العملية
            _buildExperiences(),

            // قسم التعليم
            _buildEducation(),

            // قسم المهارات
            _buildSkills(),
          ],
        ),
      ),
    );
  }

  // رأس الصفحة
  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.teal[50],
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.teal.withOpacity(0.1),
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            'سيرة ذاتية',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.teal[900],
            ),
          ),
          SizedBox(height: 10),
          Text(
            controller.name,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: Colors.teal[800],
            ),
          ),
          SizedBox(height: 5),
          Text(
            controller.jobTitle,
            style: TextStyle(
              fontSize: 18,
              color: Colors.teal[700],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // قسم المعلومات الشخصية
  Widget _buildPersonalInfo() {
    return _buildSection(
      title: 'المعلومات الشخصية',
      children: [
        _buildInfoRow('الاسم', controller.name, editable: false),
        _buildInfoRow('الجنسية', controller.gender, editable: false),
        _buildInfoRow('تاريخ الميلاد', controller.birthDate, editable: false),
        _buildInfoRow('الحالة الاجتماعية', controller.maritalStatus, editable: false),
        Obx(() => _buildInfoRow('الهاتف', controller.phone.value, editable: true)),
        Obx(() => _buildInfoRow('البريد الإلكتروني', controller.email.value, editable: true)),
        _buildInfoRow('وسائل التواصل', controller.socialMedia, editable: false),
      ],
    );
  }

  // قسم الخبرات
  Widget _buildExperiences() {
    return _buildSection(
      title: 'الخبرات العملية',
      children: controller.experiences.map((exp) {
        return _buildExperienceItem(
          exp['position']!,
          exp['company']!,
          exp['period']!,
        );
      }).toList(),
    );
  }

  // قسم التعليم
  Widget _buildEducation() {
    return _buildSection(
      title: 'التعليم',
      children: controller.educations.map((edu) {
        return _buildEducationItem(
          edu['institution']!,
          edu['degree']!,
          edu['period']!,
        );
      }).toList(),
    );
  }

  // قسم المهارات
  Widget _buildSkills() {
    return _buildSection(
      title: 'المهارات',
      children: controller.skills.map((skill) {
        return _buildSkillItem(skill);
      }).toList(),
    );
  }

  // ========== Widgets مساعدة ==========

  Widget _buildSection({required String title, required List<Widget> children}) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.teal[100],
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(10),
                topLeft: Radius.circular(10),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal[900],
                  ),
                ),
                SizedBox(width: 8),
                Icon(Icons.label_important, color: Colors.teal[700], size: 18),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(10),
                bottomLeft: Radius.circular(10),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 5,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: children,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, {bool editable = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // قيمة الحقل
          GestureDetector(
            onTap: editable ? () => controller.editField(label, value) : null,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.teal[50],
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: editable ? Colors.teal : Colors.transparent,
                  width: editable ? 1 : 0,
                ),
              ),
              child: Row(
                children: [
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.teal[800],
                      fontWeight: editable ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  if (editable) ...[
                    SizedBox(width: 5),
                    Icon(Icons.edit, size: 14, color: Colors.teal),
                  ],
                ],
              ),
            ),
          ),
          SizedBox(width: 10),
          Text(
            ': $label',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.teal[900],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExperienceItem(String position, String company, String period) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Icon(Icons.work_outline, size: 16, color: Colors.teal[700]),
              SizedBox(width: 6),
              Text(
                position,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.teal[800],
                ),
              ),
            ],
          ),
          if (company.isNotEmpty) ...[
            SizedBox(height: 4),
            Text(
              company,
              style: TextStyle(fontSize: 16, color: Colors.teal[700]),
            ),
          ],
          if (period.isNotEmpty) ...[
            SizedBox(height: 2),
            Text(period, style: TextStyle(fontSize: 14, color: Colors.teal[600])),
          ],
        ],
      ),
    );
  }

  Widget _buildEducationItem(String institution, String degree, String period) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Icon(Icons.school_outlined, size: 16, color: Colors.teal[700]),
              SizedBox(width: 6),
              Text(
                institution,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.teal[800],
                ),
              ),
            ],
          ),
          SizedBox(height: 4),
          Text(degree, style: TextStyle(fontSize: 16, color: Colors.teal[700])),
          SizedBox(height: 2),
          Text(period, style: TextStyle(fontSize: 14, color: Colors.teal[600])),
        ],
      ),
    );
  }

  Widget _buildSkillItem(String skill) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.teal[50],
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.teal, width: 1),
            ),
            child: Text(
              skill,
              style: TextStyle(fontSize: 16, color: Colors.teal[800]),
            ),
          ),
          SizedBox(width: 10),
          Icon(Icons.check_circle, size: 16, color: Colors.teal),
        ],
      ),
    );
  }

  // عرض خيارات التعديل
  void _showEditOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'تعديل المعلومات',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal[900],
                ),
              ),
              SizedBox(height: 20),
              ListTile(
                leading: Icon(Icons.phone, color: Colors.teal),
                title: Text('تعديل رقم الهاتف'),
                trailing: Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Navigator.pop(context);
                  _showEditPhoneDialog();
                },
              ),
              Divider(),
              ListTile(
                leading: Icon(Icons.email, color: Colors.teal),
                title: Text('تعديل البريد الإلكتروني'),
                trailing: Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Navigator.pop(context);
                  _showEditEmailDialog();
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  minimumSize: Size(double.infinity, 50),
                ),
                child: Text('إغلاق'),
              ),
            ],
          ),
        );
      },
    );
  }

  // دايالوج تعديل الهاتف
  void _showEditPhoneDialog() {
    final phoneController = TextEditingController(text: controller.phone.value);

    showDialog(
      context: Get.context!,
      builder: (context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: Text('تعديل رقم الهاتف'),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    labelText: 'رقم الهاتف',
                    hintText: 'أدخل رقم هاتفك',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.phone),
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'يمكنك إضافة أي رقم هاتف تريده',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Get.back(),
                child: Text('إلغاء', style: TextStyle(color: Colors.red)),
              ),
              ElevatedButton(
                onPressed: () {
                  if (phoneController.text.isNotEmpty) {
                    controller.updatePhone(phoneController.text);
                    Get.back();
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                ),
                child: Text('حفظ'),
              ),
            ],
          ),
        );
      },
    );
  }

  // دايالوج تعديل البريد الإلكتروني
  void _showEditEmailDialog() {
    final emailController = TextEditingController(text: controller.email.value);

    showDialog(
      context: Get.context!,
      builder: (context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: Text('تعديل البريد الإلكتروني'),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: 'البريد الإلكتروني',
                    hintText: 'example@domain.com',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.email),
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'يجب أن يحتوي على @ واسم نطاق صحيح',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Get.back(),
                child: Text('إلغاء', style: TextStyle(color: Colors.red)),
              ),
              ElevatedButton(
                onPressed: () {
                  final email = emailController.text.trim();
                  if (email.isNotEmpty && email.contains('@')) {
                    controller.updateEmail(email);
                    Get.back();
                  } else {
                    Get.snackbar('خطأ', 'يرجى إدخال بريد إلكتروني صحيح');
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                ),
                child: Text('حفظ'),
              ),
            ],
          ),
        );
      },
    );
  }
}