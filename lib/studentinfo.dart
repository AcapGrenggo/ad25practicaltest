import 'package:flutter/material.dart';

class StudentInfoPage extends StatelessWidget {
  final Map<String, String> student;

  const StudentInfoPage({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFE31515),
        title: const Text(
          'INFORMATION STUDENT',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              CircleAvatar(
                backgroundImage: NetworkImage(student['image']!),
                radius: 80,
              ),
              const SizedBox(height: 20),

              Text(
                student['name']!,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Class: ${student['class']}',
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 25),

              infoRow('Student ID Number', student['student id number']!),
              infoRow('Email Address', student['student email address']!),
              infoRow('Phone Number', student['student phone number']!),
              infoRow('Academic Advisor', student['student academic advisor']!),
            ],
          ),
        ),
      ),
    );
  }
  Widget infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Column(
        children: [
          Text(
            '$title:',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
