class UserModel {
  String id;
  String name;
  int age;
  String email;
  String? phone;
  String? address;
  String? about;

  UserModel({
    required this.id,
    required this.name,
    required this.age,
    required this.email,
    this.phone,
    this.address,
    this.about,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      name: map['name'],
      age: map['age'],
      email: map['email'],
      phone: map['phone'],
      address: map['address'],
      about: map['about'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'email': email,
      'phone': phone,
      'address': address,
      'about': about,
    };
  }
}