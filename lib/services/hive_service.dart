import 'package:first_app/model/contactsm.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart' as path_provider;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'contactsm.dart';

class HiveService {
  static const String contactsBox = 'contactsBox';
  static late Box<TContact> _box;

  // Initialize Hive
  static Future<void> init() async {
    WidgetsFlutterBinding.ensureInitialized();
    
    if (!kIsWeb) {
      // For mobile - set path
      final appDocumentDir = await path_provider.getApplicationDocumentsDirectory();
      Hive.init(appDocumentDir.path);
    } else {
      // For web - Hive works without path initialization
      Hive.init('');
    }
    
    // Register adapter
    Hive.registerAdapter(TContactAdapter());
    
    // Open box
    _box = await Hive.openBox<TContact>(contactsBox);
  }

  // Get box instance
  static Box<TContact> get box {
    if (!Hive.isBoxOpen(contactsBox)) {
      throw Exception('Database not initialized. Call HiveService.init() first.');
    }
    return _box;
  }

  // Add contact
  static Future<void> addContact(TContact contact) async {
    try {
      // Generate new ID
      int newId = _box.isEmpty ? 1 : (_box.keys.cast<int>().reduce((a, b) => a > b ? a : b) + 1);
      contact.id = newId;
      
      await _box.put(newId, contact);
      
      Fluttertoast.showToast(
        msg: "Contact added successfully!",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
    } catch (e) {
      print("Error adding contact: $e");
      Fluttertoast.showToast(
        msg: "Error adding contact",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
      rethrow;
    }
  }

  // Get all contacts
  static List<TContact> getAllContacts() {
    try {
      return _box.values.toList();
    } catch (e) {
      print("Error getting contacts: $e");
      return [];
    }
  }

  // Delete contact
  static Future<void> deleteContact(int id) async {
    try {
      await _box.delete(id);
      Fluttertoast.showToast(
        msg: "Contact deleted successfully!",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
    } catch (e) {
      print("Error deleting contact: $e");
      Fluttertoast.showToast(
        msg: "Error deleting contact",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
      rethrow;
    }
  }

  // Update contact
  static Future<void> updateContact(TContact contact) async {
    try {
      await _box.put(contact.id, contact);
      Fluttertoast.showToast(
        msg: "Contact updated successfully!",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
    } catch (e) {
      print("Error updating contact: $e");
      Fluttertoast.showToast(
        msg: "Error updating contact",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
      rethrow;
    }
  }

  // Clear all contacts
  static Future<void> clearAllContacts() async {
    try {
      await _box.clear();
    } catch (e) {
      print("Error clearing contacts: $e");
      rethrow;
    }
  }
}