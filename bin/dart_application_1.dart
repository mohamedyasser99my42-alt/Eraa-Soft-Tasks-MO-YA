import 'package:path/path.dart';

void main() {
  // Task 1

  List<String>? studentsName;
  studentsName = [
    "Mohamed",
    "Ahmed",
    "Ali",
    "Hassan",
    "Abdullah",
    "Khalid",
    "Anass",
    "Asmaa",
    "Nasser",
  ];
  studentsName.add("Yasser");
  studentsName.remove("Asmaa");
  print(studentsName.length);
  print(studentsName.first);
  print(studentsName ?? "There is no Student");
  print(studentsName);

  // Task 2

  Set<int>? numbers;
  numbers = {10, 20, 30, 10, 40, 20};
  print(numbers);
  print(numbers.contains(30));
  numbers.remove(20);
  print(numbers ?? "There is no number");
  print(numbers);

  // Task 3

  Map<String, double>? productsWithPrice;
  productsWithPrice = {"Laptop": 1500.0, "Smartphone": 800.0, "Tablet": 400.0};
  print(productsWithPrice.keys);
  print(productsWithPrice["Smartphone"]);
  print(productsWithPrice.containsKey("keyboard"));
  print(productsWithPrice ?? "0.0");

  print(productsWithPrice);

  greetUser("Mohamed");
  greetUser("Anas");
  greetUser(null);

  calculateAge(2015);
  calculateAge(1999);
  calculateAge(1980);
  calculateAge();
}

// Task 4

void greetUser([String? name]) {
  print("Hello, ${name ?? "Guest"}!");
}

// Task 5

void calculateAge([int? userBirthYear]) {
  int age;
  if (userBirthYear == null) {
    age = 0;
  } else {
    age = 2026 - userBirthYear;
  }
  print(age);
}
