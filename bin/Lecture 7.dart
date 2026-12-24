void main() {
  BankAccount account = BankAccount('Mohamed', 123456, 10000);
  print(account.deposit(1000));
  print(account.withdraw(500));

  Employee employee = Employee('Yasser', 1, 50000);
  print(employee.displayInfo());
  print(employee.increaseSalary(5000));

  Dog dog = Dog('Dog', 2);
  dog.eat();
  dog.makeSound();

  Cat cat = Cat('Cat', 3);
  cat.eat();
  cat.makeSound();

  Bird bird = Bird('Bird', 1);
  bird.eat();
  bird.makeSound();
  //
  Student student = Student('Ahmed', 123, 80);
  student.grade = 150;
  print(student.displayInfo());

  Manager m1 = Manager("Ahmed", 45, 55000, 12);
  Developer d1 = Developer("Mohamed", 55, 1100, "Dart");
  Developer d2 = Developer("Yasser", 90, 1150, "Java");

  m1.infoData();
  m1.displayRole();
  d1.infoData();
  d1.displayRole();
  d2.infoData();
  d2.displayRole();
}

// Task 1

class BankAccount {
  String _accountHolder;
  int _accountNumber;
  double _balance;
  BankAccount(this._accountHolder, this._accountNumber, this._balance);
  String get accountHolder => _accountHolder;
  int get accountNumber => _accountNumber;
  double get balance => _balance;

  set accountHolder(String value) {
    _accountHolder = value;
  }

  double deposit(double amount) {
    if (amount < 0) {
      print('Deposit amount cannot be negative');
    }
    _balance += amount;
    return _balance;
  }

  double withdraw(double amount) {
    if (amount < 0) {
      print('Withdraw amount cannot be negative');
    }
    if (amount > _balance) {
      print('Incorrect balance');
    }
    _balance -= amount;
    return _balance;
  }
}

// Task 2

class Employee {
  String _name;
  int _id;
  double _salary;

  Employee(this._name, this._id, this._salary);

  String get name => _name;
  int get id => _id;
  double get salary => _salary;

  set salary(double value) {
    if (value < 0) {
      print('Salary cannot be negative');
    }
    _salary = value;
  }

  String displayInfo() {
    return 'Name: $_name, ID: $_id, Salary: $_salary';
  }

  double increaseSalary(double amount) {
    if (amount < 0) {
      print('Increase amount cannot be negative');
    }
    _salary += amount;
    return _salary;
  }
}

// Task 3

abstract class Animal {
  String name;
  int age;

  Animal(this.name, this.age);

  void eat() {
    print('$name is eating');
  }

  void makeSound() {}
}

class Dog extends Animal {
  Dog(super.name, super.age);

  @override
  void makeSound() {
    print('$name says Woof Woof');
  }
}

class Cat extends Animal {
  Cat(super.name, super.age);

  @override
  void makeSound() {
    print('$name says Meow Meow');
  }
}

class Bird extends Animal {
  Bird(super.name, super.age);

  @override
  void makeSound() {
    print('$name says Tweet Tweet');
  }
}

// Task 4

class Student {
  String _name;
  int _studentId;
  double _grade;

  Student(this._name, this._studentId, this._grade);

  String get name => _name;
  int get studentId => _studentId;
  double get grade => _grade;

  set grade(double value) {
    if (value < 0 || value > 100) {
      print('Grade must be between 0 and 100');
    } else {
      _grade = value;
    }
  }

  String displayInfo() {
    return 'Name: $_name, Student ID: $_studentId, Grade: $_grade';
  }
}

// Task 5

abstract class Employee2 {
  String name;
  int employeeId;
  double _salary;

  Employee2(this.name, this.employeeId, this._salary);
  double get salary => _salary;
  set salary(double value) {
    value = _salary;
  }

  void displayRole() {}
  void infoData() {}
}

class Manager extends Employee2 {
  int timeSize;
  Manager(super.name, super.employeeId, super.salary, this.timeSize);

  @override
  displayRole() {
    print("I am a Manager");
  }

  @override
  infoData() {
    print(
      "Manager Name $name , ID  $employeeId , His Salary $salary ,With Time Size $timeSize",
    );
  }
}

class Developer extends Employee2 {
  String programmingLanguage;
  Developer(
    super.name,
    super.employeeId,
    super.salary,
    this.programmingLanguage,
  );
  @override
  displayRole() {
    print("I am a Developer");
  }

  @override
  infoData() {
    print(
      "Developer Name $name , ID  $employeeId , His Salary $salary , With Programming Language $programmingLanguage",
    );
  }
}
