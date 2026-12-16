import 'package:flutter/material.dart';
import 'package:pocket_tracker/pages/local_storage.dart';
import 'package:pocket_tracker/import.dart';
import 'package:provider/provider.dart';

import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorage.init();
  final savedTheme = await LocalStorage.getDarkMode();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ThemeProvider(initialTheme: savedTheme),
        ),
        ChangeNotifierProvider(create: (_) => TransactionProvider()),
        ChangeNotifierProvider(create: (_)=>BudgetProvider())
      ],
      child:App(),
    ),
  );
}
