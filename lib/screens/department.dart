import 'package:flutter/material.dart';

class DepartmentPage extends StatelessWidget {
  const DepartmentPage({super.key});

  // ตัวอย่างข้อมูล API
  final List<Map<String, String>> apiInfo = const [
    {
      'method': 'GET',
      'endpoint': '/api/departments',
      'description': 'ดึงข้อมูลแผนกทั้งหมด',
    },
    {
      'method': 'POST',
      'endpoint': '/api/departments',
      'description': 'เพิ่มข้อมูลแผนกที่ละแผนก',
    },
    {
      'method': 'PUT',
      'endpoint': '/api/departments/{id}',
      'description': 'แก้ไขข้อมูลแผนกที่ละแผนกตาม id',
    },
    {
      'method': 'DELETE',
      'endpoint': '/api/departments/{id}',
      'description': 'ลบข้อมูลแผนกที่ละแผนก',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Department API"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: apiInfo.length,
        itemBuilder: (context, index) {
          final api = apiInfo[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Method: ${api['method']}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Endpoint: ${api['endpoint']}',
                    style: const TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Description: ${api['description']}',
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}