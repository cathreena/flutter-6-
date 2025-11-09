class Account {
  int? id;
  String accountHolder;
  double balance;

  Account({
    this.id,
    required this.accountHolder,
    required this.balance,
  });

  factory Account.fromRow(Map<String, dynamic> row) {
    return Account(
      id: row['id'],
      accountHolder: row['accountHolder'],
      balance: row['balance'],
    );
  }
}
