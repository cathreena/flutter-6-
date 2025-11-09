import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'account.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();
  DatabaseHelper._privateConstructor();

  Future<void> insertAccount(Account account) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> stored = prefs.getStringList('accounts') ?? [];
    stored.add(jsonEncode({
      'id': DateTime.now().millisecondsSinceEpoch,
      'accountHolder': account.accountHolder,
      'balance': account.balance,
    }));
    await prefs.setStringList('accounts', stored);
  }

  Future<List<Account>> readAllAccounts() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> stored = prefs.getStringList('accounts') ?? [];
    return stored
        .map((jsonStr) => Account.fromRow(jsonDecode(jsonStr)))
        .toList();
  }
}
