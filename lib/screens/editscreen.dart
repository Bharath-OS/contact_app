import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../Provider/app_provider.dart';

class EditContacts extends StatefulWidget {
  final int index;
  const EditContacts({required this.index, super.key});

  @override
  State<EditContacts> createState() => _EditContactsState();
}
class _EditContactsState extends State<EditContacts> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneNumberController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _nameController.text = context
        .read<ContactsProvider>()
        .contacts[widget.index]
        .name;
    _emailController.text = context
        .read<ContactsProvider>()
        .contacts[widget.index]
        .email;
    _phoneNumberController.text = context
        .read<ContactsProvider>()
        .contacts[widget.index]
        .phoneNumber;
  }

  @override
  void dispose() {
    _nameController.clear();
    _emailController.clear();
    _phoneNumberController.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      icon: Icon(Icons.people),
      title: Text("Edit Contact"),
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
                } else if (value.length > 10) {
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
    );
  }

  void _cancel(BuildContext context) {
    Navigator.pop(context);
  }

  void _save(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      final contact = context.read<ContactsProvider>().contacts[widget.index];

      context.read<ContactsProvider>().updateContact(
          _nameController.text,
          _emailController.text,
          _phoneNumberController.text,
          contact.id
      );
      Navigator.pop(context);
    }
  }
}