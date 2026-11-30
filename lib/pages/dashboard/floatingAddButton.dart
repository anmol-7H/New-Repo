import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:moneyflow/pages/transaction/add_transaction.dart';
import 'package:provider/provider.dart';

import '../../provider/transactionProvider.dart';
import '../../route/route.dart';

class Floatingaddbutton extends StatelessWidget {
  const Floatingaddbutton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      elevation: 0,
      foregroundColor: Colors.white,
      backgroundColor: Colors.green,
      onPressed: () async {
        final result = await Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => AddTransaction()),
        );

        if (!context.mounted) return;

        if (result == true) {
          context.read<TransactionProvider>().loadTransactions();
        }
      },
      child: Icon(Icons.add),
    );
  }
}
