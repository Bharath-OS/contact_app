import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:week12/Provider/app_provider.dart';

class ContactPreview extends StatelessWidget {
  final index;
  const ContactPreview({super.key,required this.index});

  @override
  Widget build(BuildContext context) {
    final contact = context.read<ContactsProvider>().contacts[index];
    return AlertDialog(
        title: Text(contact.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Email : ${contact.email}"),
            Text("Phone : ${contact.phoneNumber}"),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("Close"),
          ),
        ],
      );
  }
}
