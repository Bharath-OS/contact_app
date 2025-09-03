import 'package:flutter/material.dart';
import 'package:week12/Models/contacts.dart';
import '../AppStorage/data_base_services.dart';

class ContactsProvider extends ChangeNotifier {
  final DataBaseServices _dbService = DataBaseServices.instance;
  List<Contacts> _contacts = [];

  List<Contacts> get contacts => _contacts;

  Future<void> fetchContacts() async {
    _contacts = await _dbService.getContacts();
    notifyListeners();
  }

  Future<void> addContact(String name, String email, String phoneNumber) async {
    await _dbService.addContact(name, email, phoneNumber);
    await fetchContacts(); // Refresh list after adding
  }
  Future<void> updateContact(String name, String email, String phoneNumber, int id) async{
    await _dbService.updateContact(name, email, phoneNumber, id);
    await fetchContacts();
  }

  Future<void> deleteContact(int id) async{
    await _dbService.deleteContact(id);
    await fetchContacts();
  }
}