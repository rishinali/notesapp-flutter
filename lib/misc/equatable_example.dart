import 'package:equatable/equatable.dart';

class Student extends Equatable {
  const Student({
    required this.rollNo,
    required this.name,
  });

  final int rollNo;
  final String name;

  @override
  List<Object?> get props => [
    rollNo,
    name,
  ];
}

class Student2 {
  const Student2({
    required this.rollNo,
    required this.name,
  });

  final int rollNo;
  final String name;
}

void main() {
  var s1 = Student(rollNo: 1, name: 'Student');
  var s2 = Student(rollNo: 1, name: 'Student');


  var s3 = const Student2(rollNo: 1, name: 'Student');
  var s4 = const Student2(rollNo: 1, name: 'Student');

  print('S1 hash = ${s1.hashCode} and S2 hash = ${s2.hashCode}');
  print('S3 hash = ${s3.hashCode} and S4 hash = ${s4.hashCode}');
}