import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:moneyflow/pages/local_storage.dart';
import 'package:moneyflow/pages/settings/currency_screen.dart';
import 'package:moneyflow/pages/settings/export_data.dart';
import 'package:moneyflow/pages/settings/language_screen.dart';
import 'package:moneyflow/pages/settings/notification_screen.dart';
import 'package:moneyflow/provider/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../database/dbHelper.dart';

class Setting extends StatefulWidget {
  const Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {
  File? profileImage;

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);
    final prefs = await SharedPreferences.getInstance();

    if (image != null) {
      await prefs.setString('profileImage', image.path);
      setState(() {
        profileImage = File(image.path);
      });
    }
  }

  String? username;
  void user() {
    final name = LocalStorage.prefs.getString('userName');

    setState(() {
      username = name ?? 'User';
    });
  }

  @override
  void initState() {
    user();
    loadImage();
    super.initState();
  }

  Future<void> loadImage() async {
    final prefs = await SharedPreferences.getInstance();
    final path = prefs.getString('profileImage');

    if (path != null && File(path).existsSync()) {
      setState(() {
        profileImage = File(path);
      });
    }
  }

  void deletedb() async {
    final records = await Dbhelper.getInstance().getallNotes();
    for (final record in records) {
      debugPrint(record.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Settings", style: TextStyle(fontWeight: .bold)),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.inversePrimary,
                borderRadius: BorderRadius.circular(25),
              ),
              height: 100,

              child: Row(
                mainAxisAlignment: .start,

                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: profileImage != null
                        ? FileImage(profileImage!)
                        : null,
                    child: profileImage == null
                        ? const Icon(Icons.person, size: 50)
                        : null,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 15,
                    ),
                    child: Column(
                      crossAxisAlignment: .start,
                      mainAxisAlignment: .center,
                      children: [
                        Text(
                          username!,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Spacer(),

                  IconButton(
                    onPressed: pickImage,
                    icon: const Icon(Icons.camera_alt, color: Colors.white),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Text(
                "Preferences",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            ListTile(
              leading: Icon(Icons.dark_mode_rounded),
              title: Text("Dark Mode"),
              trailing: CupertinoSwitch(
                value: context.watch<ThemeProvider>().isDarkMode,
                onChanged: (value) {
                  setState(() {
                    // LocalStorage.setDarkMode(value);
                    // Provider.of<ThemeProvider>(context, listen: false).trigger();
                    context.read<ThemeProvider>().trigger();
                  });
                },
              ),
            ),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LanguageScreen()),
                );
              },
              child: ListTile(
                leading: Icon(Icons.language_rounded),
                title: Text("Language"),
                trailing: Icon(Icons.arrow_forward_ios),
              ),
            ),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CurrencyScreen()),
                );
              },
              child: ListTile(
                leading: Icon(Icons.currency_exchange_rounded),
                title: Text("Currency"),
                trailing: Icon(Icons.arrow_forward_ios),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Text(
                "Data Management",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ExportData()),
                );
              },
              child: ListTile(
                leading: Icon(Icons.share_rounded),
                title: Text("Export Data"),
                trailing: Icon(Icons.arrow_forward_ios),
              ),
            ),
            ListTile(
              contentPadding: EdgeInsets.symmetric(horizontal: 15),
              leading: Icon(Icons.cleaning_services_outlined),
              title: Text("Clear Data"),
              trailing: IconButton(
                onPressed: () async {
                  final shouldDelete = await showDialog<bool>(
                    context: context,
                    builder: (dialogContext) => AlertDialog(
                      title: const Text('Delete All Data'),
                      content: const Text(
                        'This action cannot be undone. Once your data is deleted, it cannot be recovered.',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(dialogContext, false);
                          },
                          child: const Text('Cancel'),
                        ),
                        FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () {
                            Navigator.pop(dialogContext, true);
                          },
                          child: const Text('Delete'),
                        ),
                      ],
                    ),
                  );

                  if (shouldDelete != true) return;

                  if (!context.mounted) return;

                  setState(() {
                    LocalStorage.prefs.clear();
                    Dbhelper.getInstance().allDeleteNote();
                    Dbhelper.getInstance().deleteAllBudget();
                  });
                },
                icon: Icon(Icons.delete, color: Colors.red),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Text("App", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => NotificationScreen()),
                );
              },
              child: ListTile(
                contentPadding: EdgeInsets.symmetric(horizontal: 15),
                leading: Icon(Icons.notifications_active),
                title: Text("Notifications"),
                trailing: IconButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/notification');
                  },
                  icon: Icon(Icons.arrow_forward_ios),
                ),
              ),
            ),
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, '/about');
              },
              child: ListTile(
                leading: Icon(Icons.info),
                title: Row(
                  children: [
                    Text("About"),
                    SizedBox(width: 5),
                    Text("Moneyflow", style: TextStyle(fontWeight: .bold)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
