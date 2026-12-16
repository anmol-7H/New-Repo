import 'package:flutter/cupertino.dart';
import 'package:pocket_tracker/import.dart';

class TransactionProvider extends ChangeNotifier {
  List<Map<String, Object?>> transactions = [];

  Future<void> loadTransactions() async {
    transactions = await Dbhelper.getInstance().viewAllNotes();

    notifyListeners();
  }
}
