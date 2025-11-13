import 'package:flutter/material.dart';
import 'package:test_2025/studentinfo.dart';

class ListStudentPage extends StatefulWidget {
  const ListStudentPage({super.key});

  @override
  State<ListStudentPage> createState() => _ListStudentPageState();
}

class _ListStudentPageState extends State<ListStudentPage> {
  final List<Map<String, String>> students = [
    {
      'image': 'https://img.freepik.com/free-vector/cute-cool-boy-dabbing-pose-cartoon-vector-icon-illustration-people-fashion-icon-concept-isolated_138676-5680.jpg?semt=ais_hybrid&w=740&q=80',
      'name': 'Asyraf Eiman Bin Mazlan',
      'class': '4A',
      'student id number': 'DFI2401001',
      'student email address': 'romeoasyraf@gmail.com',
      'student phone number': '0137672678',
      'student academic advisor': 'MS.NORAZUIN BINTI MD AYOB'
    },
    {
      'image': 'https://img.pikbest.com/png-images/20241203/cartoon-man-wearing-suit-and-tie-3d-icon-isolated-on-transparent-background-_11161426.png!sw800',
      'name': 'Danial Bin Nizam',
      'class': '3A',
      'student id number': 'DFI2401002',
      'student email address': 'danial@gmail.com',
      'student phone number': '0135261722',
      'student academic advisor': 'MS.NORALIA BINTI KAMARUDDIN'
    },
    {
      'image': 'https://img.pikbest.com/origin/09/35/16/38DpIkbEsTKg6.png!sw800',
      'name': 'Ahmad Bin Albab',
      'class': '3A',
      'student id number': 'DFI2401003',
      'student email address': 'ahmad@gmail.com',
      'student phone number': '0122516361',
      'student academic advisor': 'MS.ALIA BINTI AHSAN'
    },
    {
      'image': 'https://png.pngtree.com/png-clipart/20240113/original/pngtree-cute-cool-guy-pat-cartoon-vector-icon-illustration-isolated-character-fashion-png-image_14102412.png',
      'name': 'Aqil Bin Ali',
      'class': '4A',
      'student id number': 'DFI2401004',
      'student email address': 'aqil@gmail.com',
      'student phone number': '012273711',
      'student academic advisor': 'MS.NORA BINTI HASHIM'
    },
    {
      'image': 'https://png.pngtree.com/png-clipart/20250504/original/pngtree-icon-flat-illustration-male-wearing-tshirt-vector-png-image_19851092.png',
      'name': 'Buntat Bin Bunchit',
      'class': '4A',
      'student id number': 'DFI2401005',
      'student email address': 'buntat@gmail.com',
      'student phone number': '01231283619',
      'student academic advisor': 'MS.QAISARA BINTI NORDHIN'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFE63131),
        title: const Text(
          'STUDENT KKTMPJ',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView.builder(
          itemCount: students.length,
          itemBuilder: (context, index) {
            final student = students[index];
            return Card(
              color: const Color(0xFFD9D9D9),
              margin: const EdgeInsets.symmetric(vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(student['image']!),
                  radius: 30,
                ),
                title: Text(
                  student['name']!,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                subtitle: Text(
                  'Class: ${student['class']}',
                  style: const TextStyle(color: Colors.black54),
                ),
                trailing: const Icon(Icons.arrow_forward_ios_rounded),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => StudentInfoPage(student: student),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
