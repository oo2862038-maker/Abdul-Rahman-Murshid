import 'dart:io';

void main() {
  print("Enter student name:");
  String studentName = stdin.readLineSync()!;

  print("Enter exam score:");
  int examScore = int.parse(stdin.readLineSync()!);

  examScore += 5;

  print("Student Name: $studentName");
  print("Score after bonus: $examScore");

  if (examScore >= 50) {
    print("Passed");
  } else {
    print("Failed");
  }
}