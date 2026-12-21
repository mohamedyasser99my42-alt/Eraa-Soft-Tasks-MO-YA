void main() {
  bankAccount account = bankAccount();
  account.balance = 10000;
  account.deposit(1000);
  account.withdraw(500);

  print('Balance: ${account.balance}');
}

class bankAccount {
  double _balance = 0;

  double get balance => _balance;

  set balance(double value) {
    if (value < 0) {
      print('Balance cannot be negative');
    }
    _balance = value;
  }

  void deposit(double amount) {
    if (amount < 0) {
      print('Deposit amount cannot be negative');
    }
    _balance += amount;
  }

  void withdraw(double amount) {
    if (amount < 0) {
      print('Withdraw amount cannot be negative');
    }
    if (amount > _balance) {
      print('Incorrect balance');
    }
    _balance -= amount;
  }
}
