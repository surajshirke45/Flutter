// lib/models/user_modal.dart

class UserModel {
  String id;
  String name;
  String email;
  String mobile;
  String dateOfBirth;
  String gender;
  final String? profilePic;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.mobile,
    required this.dateOfBirth,
    required this.gender,
    this.profilePic,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'mobile': mobile,
      'dateOfBirth': dateOfBirth,
      'gender': gender,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      name: map['name'],
      email: map['email'],
      mobile: map['mobile'],
      dateOfBirth: map['dateOfBirth'],
      gender: map['gender'],
      profilePic: map['profilePic'],
    );
  }
  UserModel copyWith({
    String? profilePic,
  }) {
    return UserModel(
      id: id,
      name: name,
      email: email,
      mobile: mobile,
      dateOfBirth: dateOfBirth,
      gender: gender,
      profilePic: profilePic ?? this.profilePic,
    );
  }
}
