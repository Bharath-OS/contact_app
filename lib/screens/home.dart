import 'package:flutter/material.dart';
import 'package:week12/AppStorage/data_base_services.dart';
import 'package:week12/Screens/login.dart';

import '../local_storage.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final DataBaseServices dbService = DataBaseServices.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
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
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Welcome to the Home Screen!'),
            MaterialButton(
              onPressed: () {
                print("hello");
              },
              child: const Text("Hello"),
            ),
          ],
        ),
      ),
      floatingActionButton: addContacts(),
    );
  }
}

class addContacts extends StatelessWidget {
  addContacts({super.key});
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneNumberController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            icon: Icon(Icons.people),
            title: Text("New Contact"),
            content: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(width: 5),
                      ),
                      labelText: "Enter Name",
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter some text';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(width: 5),
                      ),
                      labelText: "Enter Email",
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter some text';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    controller: _phoneNumberController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(width: 5),
                      ),
                      labelText: "Enter Phone Number",
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter some text';
                      }
                      else if(value.length > 10){
                        return "Enter a valid phone number";
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
            actions: [
              ElevatedButton(
                onPressed: () {
                  _cancel(context);
                },
                child: Text("Cancel"),
              ),
              ElevatedButton(onPressed: () => _save(context), child: Text("Save")),
            ],
          ),
        );
      },
      child: Icon(Icons.person_add, size: 30),
    );
  }
  void _cancel(BuildContext context) {
    Navigator.pop(context);
  }

  void _save(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      Navigator.pop(context);
    }
  }
}


