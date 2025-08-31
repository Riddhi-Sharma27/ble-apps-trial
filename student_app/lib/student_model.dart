class Student {
  final String name;
  final String roll;
  final String className;
  bool attendance;

  Student({
    required this.name,
    required this.roll,
    required this.className,
    this.attendance = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'roll': roll,
      'className': className,
      'attendance': attendance ? 1 : 0,
    };
  }
}
