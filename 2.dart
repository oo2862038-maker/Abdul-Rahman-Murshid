void main() {
  List<Map<String, dynamic>> students = [
    {
      "name": "MAKI",
      "Age": 20,
      "score": 90,
    },
    {
      "name": "Ali",
      "Age": 25,
      "score": 88,
    },
    {
      "name": "Ahmed",
      "Age": 22,
      "score": 55,
    }
  ];

  void addStudent({
    String? name,
    int? age,
    int? score,
  }) {
    students.add({
      "name": name,
      "Age": age,
      "score": score,
    });
  }

  addStudent(
    name: "Sara",
    age: 19,
    score: 75,
  );

  print("الطلاب الذين درجاتهم أكبر من 60:");

  for (int i = 0; i < students.length; i++) {
    if (students[i]["score"] > 60) {
      print(students[i]);
    }
  }
}