import 'package:flutter/material.dart';
import 'db_helper.dart';
import 'student_model.dart';
import 'student_ble.dart';

void main() {
  runApp(const StudentApp());
}

class StudentApp extends StatelessWidget {
  const StudentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student App',
      home: SignupScreen(),
    );
  }
}

class SignupScreen extends StatefulWidget {
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _nameController = TextEditingController();
  final _rollController = TextEditingController();
  final _classController = TextEditingController();

  void _saveStudent() async {
    final student = Student(
      name: _nameController.text,
      roll: _rollController.text,
      className: _classController.text,
    );
    await DBHelper.insertStudent(student);
    Navigator.push(context, MaterialPageRoute(builder: (_) => AttendanceScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Student Signup")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _nameController, decoration: const InputDecoration(labelText: "Name")),
            TextField(controller: _rollController, decoration: const InputDecoration(labelText: "Roll No")),
            TextField(controller: _classController, decoration: const InputDecoration(labelText: "Class")),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _saveStudent, child: const Text("Save & Continue")),
          ],
        ),
      ),
    );
  }
}
