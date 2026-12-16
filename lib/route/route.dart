import 'package:flutter/cupertino.dart';
import 'package:pocket_tracker/import.dart';

class AppRoute {
  static const home = '/';
  static const splash = '/splash';
  static const intro = '/intro';
  static const username = '/username';
  static const transaction = '/transaction';
  static const addtransaction = '/addtransaction';
  static const transactiondetail = 'transactionDetail';
  static const budget = '/budget';
  static const report = '/report';
  static const setting = '/setting';
  static const language = '/language';
  static const currency = '/currency';
  static const export = '/export';
  static const notification = '/notification';
  static const about = '/about';
  static const addbudget = '/addbudget';

  static Map<String, WidgetBuilder> routes = {
    username: (_) => Showdialog(),
    intro: (_) => IntroScreen(),
    splash: (_) => SplashScreen(),
    home: (_) => Home(),
    transaction: (_) => TransactionScreen(),
    budget: (_) => BudgetScreen(),
    report: (_) => ReportScreen(),
    setting: (_) => Setting(),
    addtransaction: (_) => AddTransaction(),
    // transactiondetail: (_) => TransactionDetail(),
    about: (_) => AboutScreen(),
    export: (context) => ExportData(),
    notification: (context) => NotificationScreen(),
    language: (context) => LanguageScreen(),
    currency: (context) => CurrencyScreen(),

  };
}
