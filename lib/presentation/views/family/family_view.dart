import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gaith/presentation/controllers/family_controller.dart';
import 'package:gaith/data/models/family_member.dart';

class FamilyView extends StatelessWidget {
  final FamilyController controller = Get.find<FamilyController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('عائلتي'),
        centerTitle: true,
        backgroundColor: Colors.teal[700],
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () => _showAddDialog(),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        if (controller.familyMembers.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.family_restroom, size: 80, color: Colors.grey),
                SizedBox(height: 20),
                Text(
                  'لا يوجد أفراد في العائلة',
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () => _showAddDialog(),
                  child: Text('إضافة أول فرد'),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.all(10),
          itemCount: controller.familyMembers.length,
          itemBuilder: (context, index) {
            final member = controller.familyMembers[index];
            return _buildFamilyMemberCard(member);
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(),
        backgroundColor: Colors.teal[700],
        child: Icon(Icons.add),
      ),
    );
  }

  Widget _buildFamilyMemberCard(FamilyMember member) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Row(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundColor: Colors.teal[100],
              child: Icon(
                _getRelationshipIcon(member.relationship),
                color: Colors.teal[700],
                size: 24,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    member.name,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal[900],
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'صلة القرابة: ${member.relationship}',
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                  if (member.age > 0)
                    Text(
                      'العمر: ${member.age} سنة',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  if (member.occupation != null && member.occupation!.isNotEmpty)
                    Text(
                      'المهنة: ${member.occupation}',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                ],
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.edit, color: Colors.blue),
                  onPressed: () => _showEditDialog(member),
                  tooltip: 'تعديل',
                ),
                IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () => _deleteMember(member),
                  tooltip: 'حذف',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  IconData _getRelationshipIcon(String relationship) {
    String rel = relationship.toLowerCase();

    if (rel.contains('أب') || rel.contains('والد') || rel.contains('جد')) {
      return Icons.man;
    } else if (rel.contains('أم') || rel.contains('والدة') || rel.contains('جدة')) {
      return Icons.woman;
    } else if (rel.contains('ابن') || rel.contains('ابنة') || rel.contains('طفل')) {
      return Icons.child_care;
    } else if (rel.contains('زوج')) {
      return Icons.face;
    } else if (rel.contains('زوجة')) {
      return Icons.face_3;
    } else if (rel.contains('أخ') || rel.contains('أخت')) {
      return Icons.people;
    } else {
      return Icons.person;
    }
  }

  void _showAddDialog() {
    final nameController = TextEditingController();
    final relationshipController = TextEditingController();
    final ageController = TextEditingController();
    final occupationController = TextEditingController();
    final phoneController = TextEditingController();
    final notesController = TextEditingController();

    Get.dialog(
      Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: Row(
            children: [
              Icon(Icons.person_add, color: Colors.teal),
              SizedBox(width: 8),
              Text('إضافة فرد جديد'),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildTextField(
                  controller: nameController,
                  label: 'الاسم الكامل',
                  icon: Icons.person,
                  required: true,
                ),
                SizedBox(height: 10),
                _buildTextField(
                  controller: relationshipController,
                  label: 'صلة القرابة',
                  hintText: 'مثال: أب، أم، ابن، أخ، زوج',
                  icon: Icons.family_restroom,
                  required: true,
                ),
                SizedBox(height: 10),
                _buildTextField(
                  controller: ageController,
                  label: 'العمر',
                  keyboardType: TextInputType.number,
                  icon: Icons.cake,
                ),
                SizedBox(height: 10),
                _buildTextField(
                  controller: occupationController,
                  label: 'المهنة',
                  icon: Icons.work,
                ),
                SizedBox(height: 10),
                _buildTextField(
                  controller: phoneController,
                  label: 'رقم الهاتف',
                  keyboardType: TextInputType.phone,
                  icon: Icons.phone,
                ),
                SizedBox(height: 10),
                _buildTextField(
                  controller: notesController,
                  label: 'ملاحظات إضافية',
                  maxLines: 3,
                  icon: Icons.note,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: Text('إلغاء', style: TextStyle(color: Colors.red)),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.isEmpty ||
                    relationshipController.text.isEmpty) {
                  Get.snackbar(
                    'خطأ',
                    'الاسم وصلة القرابة مطلوبان',
                    backgroundColor: Colors.red,
                    colorText: Colors.white,
                  );
                  return;
                }

                final member = FamilyMember(
                  userId: '', // سيتم تعبئته في الـ Controller
                  name: nameController.text.trim(),
                  relationship: relationshipController.text.trim(),
                  age: int.tryParse(ageController.text) ?? 0,
                  occupation: occupationController.text.trim(),
                  phone: phoneController.text.trim(),
                  notes: notesController.text.trim(),
                );

                controller.addFamilyMember(member);
                Get.back();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
              ),
              child: Text('إضافة'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    String? hintText,
    IconData? icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    bool required = false,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: '$label${required ? ' *' : ''}',
        hintText: hintText,
        prefixIcon: icon != null ? Icon(icon) : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: 12,
          vertical: maxLines > 1 ? 12 : 0,
        ),
      ),
    );
  }

  void _showEditDialog(FamilyMember member) {
    final nameController = TextEditingController(text: member.name);
    final relationshipController = TextEditingController(text: member.relationship);
    final ageController = TextEditingController(text: member.age.toString());
    final occupationController = TextEditingController(text: member.occupation ?? '');
    final phoneController = TextEditingController(text: member.phone ?? '');
    final notesController = TextEditingController(text: member.notes ?? '');

    Get.dialog(
      Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: Row(
            children: [
              Icon(Icons.edit, color: Colors.blue),
              SizedBox(width: 8),
              Text('تعديل بيانات ${member.name}'),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildTextField(
                  controller: nameController,
                  label: 'الاسم الكامل',
                  icon: Icons.person,
                  required: true,
                ),
                SizedBox(height: 10),
                _buildTextField(
                  controller: relationshipController,
                  label: 'صلة القرابة',
                  icon: Icons.family_restroom,
                  required: true,
                ),
                SizedBox(height: 10),
                _buildTextField(
                  controller: ageController,
                  label: 'العمر',
                  keyboardType: TextInputType.number,
                  icon: Icons.cake,
                ),
                SizedBox(height: 10),
                _buildTextField(
                  controller: occupationController,
                  label: 'المهنة',
                  icon: Icons.work,
                ),
                SizedBox(height: 10),
                _buildTextField(
                  controller: phoneController,
                  label: 'رقم الهاتف',
                  keyboardType: TextInputType.phone,
                  icon: Icons.phone,
                ),
                SizedBox(height: 10),
                _buildTextField(
                  controller: notesController,
                  label: 'ملاحظات إضافية',
                  maxLines: 3,
                  icon: Icons.note,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: Text('إلغاء', style: TextStyle(color: Colors.red)),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.isEmpty ||
                    relationshipController.text.isEmpty) {
                  Get.snackbar(
                    'خطأ',
                    'الاسم وصلة القرابة مطلوبان',
                    backgroundColor: Colors.red,
                    colorText: Colors.white,
                  );
                  return;
                }

                final updatedMember = FamilyMember(
                  id: member.id,
                  userId: member.userId,
                  name: nameController.text.trim(),
                  relationship: relationshipController.text.trim(),
                  age: int.tryParse(ageController.text) ?? 0,
                  occupation: occupationController.text.trim(),
                  phone: phoneController.text.trim(),
                  notes: notesController.text.trim(),
                );

                controller.updateFamilyMember(updatedMember);
                Get.back();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
              ),
              child: Text('حفظ التعديلات'),
            ),
          ],
        ),
      ),
    );
  }

  void _deleteMember(FamilyMember member) {
    Get.defaultDialog(
      title: 'تأكيد الحذف',
      titlePadding: EdgeInsets.only(top: 20, bottom: 10),
      titleStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      middleText: 'هل أنت متأكد من حذف "${member.name}" من العائلة؟',
      middleTextStyle: TextStyle(fontSize: 16),
      textConfirm: 'نعم، احذف',
      textCancel: 'لا، إلغاء',
      confirmTextColor: Colors.white,
      buttonColor: Colors.red,
      cancelTextColor: Colors.teal,
      onConfirm: () {
        if (member.id != null) {
          controller.deleteFamilyMember(member.id!);
        }
        Get.back();
      },
      onCancel: () => Get.back(),
    );
  }
}