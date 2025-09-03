import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:week12/Models/contacts.dart';
import 'package:week12/Screens/contactpreview.dart';
import 'package:week12/Screens/login.dart';
import '../AppStorage/local_storage.dart';
import '../Provider/app_provider.dart';
import '../Provider/themes.dart';
import 'addContactsWidget.dart';
import 'editscreen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch contacts when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ContactsProvider>().fetchContacts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            onPressed: () {
              context.read<MyTheme>().toggleTheme();
            },
            icon: Icon(Icons.light_mode),
          ),
          IconButton(
            onPressed: () {
              LocalStorage.setLogin(false);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => LoginPage()),
              );
            },
            icon: Icon(Icons.logout_outlined),
          ),
        ],
      ),
      body: Consumer<ContactsProvider>(
        builder: (context, provider, child) {
          final contacts = provider.contacts;
          return ListView.builder(
            itemCount: contacts.length,
            itemBuilder: (context, index) {
              Contacts contact = contacts[index];
              return GestureDetector(
                onTap: () => showDialog(
                  context: context,
                  builder: (_) => ContactPreview(index: index,),
                ),
                child: ListTile(
                  title: Text(contact.name),
                  trailing: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () => showDialog(context: context, builder: (context)=>EditContacts(index: index)),
                        icon: Icon(Icons.edit),
                      ),
                      IconButton(
                        onPressed: () {
                          context.read<ContactsProvider>().deleteContact(contact.id);
                        },
                        icon: Icon(Icons.delete),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: AddContacts(),
    );
  }
}
