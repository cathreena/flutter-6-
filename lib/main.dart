import 'package:flutter/material.dart';
import 'account.dart';
import 'database_helper.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bank Account Manager',
      home: const BankAccountApp(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class BankAccountApp extends StatefulWidget {
  const BankAccountApp({super.key});

  @override
  State<BankAccountApp> createState() => _BankAccountAppState();
}

class _BankAccountAppState extends State<BankAccountApp> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _balanceController = TextEditingController();
  List<Account> _accounts = [];
  double _totalBalance = 0.0;

  Future<void> _loadAccounts() async {
    final accounts = await DatabaseHelper.instance.readAllAccounts();
    final total = accounts.fold(0.0, (sum, acc) => sum + acc.balance);
    setState(() {
      _accounts = accounts;
      _totalBalance = total;
    });
  }

  @override
  void initState() {
    super.initState();
    _loadAccounts();
  }

  Future<void> _saveAccount() async {
    if (_formKey.currentState!.validate()) {
      final name = _nameController.text.trim();
      final balance = double.tryParse(_balanceController.text.trim()) ?? 0;

      final account = Account(accountHolder: name, balance: balance);
      await DatabaseHelper.instance.insertAccount(account);

      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Account Saved')));

      _nameController.clear();
      _balanceController.clear();
      await _loadAccounts();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bank Account Manager'),
        backgroundColor: Colors.red,
      ),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Enter Account Holder Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter name!' : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _balanceController,
                decoration: const InputDecoration(
                  labelText: 'Enter Initial Balance',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter balance!' : null,
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                ),
                onPressed: _saveAccount,
                child: const Text('Save Details'),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  itemCount: _accounts.length,
                  itemBuilder: (context, index) {
                    final acc = _accounts[index];
                    return ListTile(
                      leading: CircleAvatar(
                        child: Text(acc.accountHolder[0].toUpperCase()),
                      ),
                      title: Text(acc.accountHolder),
                      subtitle: Text(
                          acc.balance == 0 ? 'Low Balance!' : 'Balance: \$${acc.balance.toStringAsFixed(2)}'),
                    );
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(color: Colors.grey.shade300, blurRadius: 4),
                  ],
                ),
                child: Text(
                  'Total Bank Balance: \$${_totalBalance.toStringAsFixed(2)}',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
