import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:moneyflow/database/dbHelper.dart';
import 'package:moneyflow/pages/transaction/detail_transaction.dart';
import 'package:flutter/services.dart';
class AddTransaction extends StatefulWidget {
  const AddTransaction({
    super.key,
    this.initialAmount,
    this.initialNote,
    this.initialCategory,
    this.initialDate,
  });

  final String? initialAmount;
  final String? initialNote;
  final String? initialCategory;
  final DateTime? initialDate;
  @override
  State<AddTransaction> createState() => _AddTransactionState();
}

class _AddTransactionState extends State<AddTransaction> {
  final balancein = TextEditingController();
  final notesCont = TextEditingController();
  final categoryController = TextEditingController();
  var selectedCategory;
  final _formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();

    balancein.text = widget.initialAmount ?? '';
    notesCont.text = widget.initialNote ?? '';

    selectedCategory = widget.initialCategory;
    categoryController.text = widget.initialCategory ?? '';

    selectedDate = widget.initialDate;
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    balancein.dispose();
    notesCont.dispose();
    categoryController.dispose();
  }

  final List<Map<String, dynamic>> categories = [
    {
      'name': 'Food',
      'backgroundColor': const Color(0xFFFFF0E6),
      'iconColor': const Color(0xFFE87532),
      'icon': Icons.restaurant,
    },
    {
      "name": "Travel",
      "backgroundColor": const Color(0xFFE6F2FF),
      "iconColor": const Color(0xFF2878C8),
      'icon': Icons.flight,
    },
    {
      "name": "Salary",
      "backgroundColor": const Color(0xFFE3F8EB),
      "iconColor": const Color(0xFF218653),
      'icon': Icons.account_balance_wallet_rounded,
    },
    {
      "name": "Shopping",
      "backgroundColor": const Color(0xFFF1E8FF),
      "iconColor": const Color(0xFF8050C8),
      'icon': Icons.shopping_bag,
    },
    {
      "name": "Bills",
      "backgroundColor": const Color(0xFFFDE8EB),
      "iconColor": const Color(0xFFD6455D),
      'icon': Icons.receipt_long,
    },
    {
      "name": "Others",
      "backgroundColor": const Color(0xFFE7EDF2),
      "iconColor": const Color(0xFF526579),
      'icon': Icons.category,
    },
  ];

  DateTime? selectedDate;
  Future<void> _selectDate() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2050),
    );

    setState(() {
      selectedDate = pickedDate;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Add Transaction", style: TextStyle(fontWeight: .bold)),
      ),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 20),
            SizedBox(
              width: 250,
              child: Form(
                key: _formKey,
                child: SizedBox(
                  width: 250,
                  child: TextFormField(
                    controller: balancein,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r'[0-9.]'),
                      ),
                    ],
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 25),
                    decoration: InputDecoration(
                      hintText: "₹ 0",
                      errorMaxLines: 2,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Please enter amount";
                      }

                      if (!RegExp(r'^\d+(\.\d{1,2})?$').hasMatch(value)) {
                        return "Please enter a valid numeric amount";
                      }

                      if (double.parse(value) <= 0) {
                        return "Amount must be greater than zero";
                      }

                      return null;
                    },
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: categories.length,
              padding: EdgeInsets.symmetric(horizontal: 5),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                childAspectRatio: 1.3,
                crossAxisCount: 3,
              ),
              itemBuilder: (context, index) {
                final category = categories[index];

                final isSelected = selectedCategory == category['name'];

                return InkWell(
                  onTap: () {
                    setState(() {
                      selectedCategory = category['name'];
                      categoryController.text = category['name'];
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.all(5),
                    margin: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? category['iconColor']
                          : category['backgroundColor'],
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected ? category['iconColor'] : Colors.grey,
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          category['icon'] as IconData,
                          size: 35,
                          color: isSelected
                              ? Colors.white
                              : category['iconColor'],
                        ),
                        SizedBox(height: 5),
                        Center(
                          child: Text(
                            category['name'] as String,
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.black87,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            TextField(
              controller: notesCont,
              keyboardType: .name,
              autocorrect: true,
              obscureText: false,
              decoration: InputDecoration(
                hintText: "Note",
                border: OutlineInputBorder(borderSide: .none, gapPadding: 0),
              ),
            ),

            Divider(
              height: 1,
              indent: 10,
              endIndent: 10,
              color: Theme.of(context).colorScheme.primary,
            ),

            TextField(
              controller: categoryController,
              keyboardType: .name,
              decoration: InputDecoration(
                enabled: false,

                hintText: "Category",
                border: OutlineInputBorder(borderSide: .none, gapPadding: 0),
              ),
            ),

            Divider(
              height: 1,
              indent: 10,
              endIndent: 10,
              color: Theme.of(context).colorScheme.primary,
            ),

            TextField(
              keyboardType: .name,
              decoration: InputDecoration(
                hintText: selectedDate != null
                    ? '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'
                    : 'No date selected',
                suffixIcon: IconButton(
                  icon: Icon(Icons.calendar_month_outlined),

                  onPressed: () {
                    _selectDate();
                  },
                ),

                border: OutlineInputBorder(borderSide: .none, gapPadding: 0),
              ),
            ),
            Divider(
              height: 1,
              indent: 10,
              endIndent: 10,
              color: Theme.of(context).colorScheme.primary,
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: .spaceEvenly,
              children: [
                ElevatedButton(
                  style: ButtonStyle(
                    fixedSize: WidgetStatePropertyAll(Size.fromWidth(130)),
                    backgroundColor: WidgetStatePropertyAll(Colors.green),
                  ),
                  onPressed: () async {
                    if (!_formKey.currentState!.validate()) {
                      return;
                    }
                    if (balancein.text.isEmpty || balancein.text == "0") {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Please enter amount")),
                      );
                      return;
                    }


                    final transactionId = await Dbhelper.getInstance().addNote(
                      note: notesCont.text,
                      category: categoryController.text,
                      amount: balancein.text,
                      type: "Income",
                      dateinput: DateFormat('yyyy-MM-dd').format(
                        selectedDate ?? DateTime.now(),
                      ),
                    );

                    if (!context.mounted) return;

                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => TransactionDetail(
                          newid: transactionId,
                          note: notesCont.text,
                          category: categoryController.text,
                          amount: balancein.text,
                          date: selectedDate ?? DateTime.now(),
                          type: true,
                        ),
                      ),
                          (route) => route.isFirst,
                    );
                  },
                  child: Text(
                    "Income",
                    style: TextStyle(color: Colors.white, fontWeight: .bold),
                  ),
                ),

                ElevatedButton(
                  style: ButtonStyle(
                    fixedSize: WidgetStatePropertyAll(Size.fromWidth(130)),
                    backgroundColor: WidgetStatePropertyAll(Colors.red),
                  ),
                  onPressed: () async {
                    if (!_formKey.currentState!.validate()) {
                      return;
                    }
                    if (balancein.text.isEmpty || balancein.text == "0") {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Please enter amount")),
                      );
                      return;
                    }

                    final transactionId = await Dbhelper.getInstance().addNote(
                      note: notesCont.text,
                      category: categoryController.text,
                      amount: balancein.text,
                      type: "Expense",
                      dateinput: DateFormat('yyyy-MM-dd').format(
                        selectedDate ?? DateTime.now(),
                      ),
                    );

                    if (!context.mounted) return;

                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => TransactionDetail(
                          newid: transactionId,
                          note: notesCont.text,
                          category: categoryController.text,
                          amount: balancein.text,
                          date: selectedDate ?? DateTime.now(),
                          type: false,
                        ),
                      ),
                          (route) => route.isFirst,
                    );
                  },
                  child: Text(
                    "Expense",
                    style: TextStyle(color: Colors.white, fontWeight: .bold),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
