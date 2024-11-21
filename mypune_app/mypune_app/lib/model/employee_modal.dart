

class EmployeeModel {
  String id;
  String name;
  String email;
  String mobile;
  String dateOfBirth;
  String gender;
  String employeeId; 
 

  EmployeeModel({
    required this.id,
    required this.name,
    required this.email,
    required this.mobile,
    required this.dateOfBirth,
    required this.gender,
    required this.employeeId,
   
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'mobile': mobile,
      'dateOfBirth': dateOfBirth,
      'gender': gender,
      'employeeId': employeeId,
     
    };
  }

  factory EmployeeModel.fromMap(Map<String, dynamic> map) {
    return EmployeeModel(
      id: map['id'],
      name: map['name'],
      email: map['email'],
      mobile: map['mobile'],
      dateOfBirth: map['dateOfBirth'],
      gender: map['gender'],
      employeeId: map['employeeId'],
      
    );
  }
}
