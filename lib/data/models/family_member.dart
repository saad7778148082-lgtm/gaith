class FamilyMember {
  int? id;
  String userId;
  String name;
  String relationship;
  int age;
  String? occupation;
  String? phone;
  String? notes;

  FamilyMember({
    this.id,
    required this.userId,
    required this.name,
    required this.relationship,
    required this.age,
    this.occupation,
    this.phone,
    this.notes,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'name': name,
      'relationship': relationship,
      'age': age,
      'occupation': occupation,
      'phone': phone,
      'notes': notes,
    };
  }

  factory FamilyMember.fromMap(Map<String, dynamic> map) {
    return FamilyMember(
      id: map['id'],
      userId: map['userId'] ?? '',
      name: map['name'] ?? '',
      relationship: map['relationship'] ?? '',
      age: map['age'] ?? 0,
      occupation: map['occupation'],
      phone: map['phone'],
      notes: map['notes'],
    );
  }
}