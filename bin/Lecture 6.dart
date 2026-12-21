void main() {
  printWelcome("Mohamed", 18);
  print(isAdult(18));
  print(divide(10, 0));
  print(add(10, 5));
  print(subtract(10, 5));
  print(multiply(10, 5));
  calculateTotal(subtotal: 1000);
  calculateTotal(subtotal: 1000, discount: 10);
  calculateTotal(subtotal: 1000, discount: 10, tax: 14);
  List<double> marks = [80, 90, 70, 60, 50, 40, 30];
  print(calculateAverage(marks));
  print(getHighestMark(marks));
  print(getLowestMark(marks));
  print(countPassedStudents(marks));
  List<int> numbers = [1, 2, 3, 4, 5];
  print(processNumbers(numbers, doubleNumber));
  print(processNumbers(numbers, squareNumber));

  Student student1 = Student("Mohamed", 27, 90);
  student1.displayInfo();
  Student student2 = Student("Ahmed", 25, 85);
  student2.displayInfo();
  Student student3 = Student("Khaled", 29, 95);
  student3.displayInfo();

  Product product1 = Product(
    name: "Laptop",
    price: 1000,
    quantity: 5,
    category: "Electronics",
  );
  product1.displayInfo();
  Product product2 = Product(
    name: "Shirt",
    price: 50,
    quantity: 10,
    category: "Clothing",
  );
  product2.displayInfo();
  Product product3 = Product(name: "Book", price: 20, quantity: 15);
  product3.displayInfo();
}

// Task 1

void printWelcome(String name, int age) {
  print("Welcome $name !, You are $age years old.");
}

bool isAdult(int age) => age >= 18;

// Task 2

int add(int a, int b) => a + b;
int subtract(int a, int b) => a - b;
int multiply(int a, int b) => a * b;
double divide(int a, int b) {
  if (b == 0) {
    print("Error: Division by zero");
    return double.infinity;
  }
  return a / b;
}

// Task 3

void calculateTotal({
  required double subtotal,
  double discount = 0,
  double tax = 0,
}) {
  print("subtotal: $subtotal \n discount: $discount \n tax: $tax");
  double total = subtotal - discount + tax;
  print("Final price of a shopping bill : $total");
}

// Task 4

double calculateAverage(List<double> marks) {
  if (marks.isEmpty) {
    print("Error: List of marks is empty");
    return 0;
  }
  double sum = marks.reduce((a, b) => a + b);
  return sum / marks.length;
}

double getHighestMark(List<double> marks) {
  if (marks.isEmpty) {
    print("Error: List of marks is empty");
    return 0;
  }
  return marks.reduce((a, b) => a > b ? a : b);
}

double getLowestMark(List<double> marks) {
  if (marks.isEmpty) {
    print("Error: List of marks is empty");
    return 0;
  }
  return marks.reduce((a, b) => a < b ? a : b);
}

int countPassedStudents(List<double> marks, {double passMark = 50}) {
  if (marks.isEmpty) {
    print("Error: List of marks is empty");
    return 0;
  }
  int passedCount = marks.where((mark) => mark >= passMark).length;
  return passedCount;
}

// Task 5

int doubleNumber(int number) => number * 2;
int squareNumber(int number) => number * number;
List<int> processNumbers(List<int> numbers, int Function(int) operation) {
  return numbers.map(operation).toList();
}

// Task 6

class Student {
  String name;
  int age;
  double grade;

  Student(this.name, this.age, this.grade);

  void displayInfo() {
    print("Name: $name, Age: $age, Grade: $grade");
  }
}

// Task 7

class Product {
  String name;
  double price;
  int quantity;
  String category;

  Product({
    required this.name,
    required this.price,
    required this.quantity,
    this.category = "General",
  });

  void displayInfo() {
    print(
      "Name: $name, Price: $price, Quantity: $quantity, Category: $category",
    );
  }
}
