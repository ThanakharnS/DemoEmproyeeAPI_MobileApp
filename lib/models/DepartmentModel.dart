class Department {
  int? departmentId;
  String departmentName;
  String departmentAddress;

  Department({
    this.departmentId,
    required this.departmentName,
    required this.departmentAddress,
  });

  // แปลงจาก JSON เป็น Object
  factory Department.fromJson(Map<String, dynamic> json) {
    return Department(
      departmentId: json['department_ID'],
      departmentName: json['department_Name'],
      departmentAddress: json['department_Address'],
    );
  }

  // แปลงจาก Object เป็น JSON
  Map<String, dynamic> toJson() {
    return {
      'department_Name': departmentName,
      'department_Address': departmentAddress,
    };
  }
}