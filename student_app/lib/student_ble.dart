import 'package:flutter/material.dart';
import 'package:flutter_reactive_ble/flutter_reactive_ble.dart';
import 'db_helper.dart';

class AttendanceScreen extends StatefulWidget {
  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  final flutterReactiveBle = FlutterReactiveBle();
  final teacherUuid = Uuid.parse("0000feed-0000-1000-8000-00805f9b34fb"); // example UUID

  @override
  void initState() {
    super.initState();
    _startScan();
  }

  void _startScan() async {
    flutterReactiveBle.scanForDevices(withServices: [teacherUuid]).listen((device) async {
      // When teacher signal detected, mark attendance
      await DBHelper.markAttendance("123"); // replace "123" with your roll number from local DB
      setState(() {}); // refresh UI
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Attendance")),
      body: Center(child: Text("Scanning for teacher...")),
    );
  }
}
