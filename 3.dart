void divide({
  required double? num1,
  required double? num2,
}) {
  try {
    double n1 = num1 ?? 8;
    double n2 = num2 ?? 1;

    if (n2 == 0) {
      throw Exception("Division by zero");
    }

    print("Result = ${n1 / n2}");
  } catch (e) {
    print("Error: لا يمكن القسمة على الصفر.");
  }
}

void main() {
  divide(
    num1: null,
    num2: 5,
  );

  divide(
    num1: 10,
    num2: 0,
  );
}