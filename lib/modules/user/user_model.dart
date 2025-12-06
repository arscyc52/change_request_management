class UserModel {
  final String id;
  final String name;
  final String role;
  final String designation;
  final String department;

  UserModel({
    required this.id,
    required this.name,
    required this.role,
    required this.designation,
    required this.department,
  });

  factory UserModel.fromJson(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'].toString(),
      name: map['username'] ?? '',
      role: map['role_name'] ?? '',
      designation: map['designation'] ?? '',
      department: map['department_name'] ?? '',
    );
  }
}