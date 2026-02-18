// Updated ContactsService (remove SQLite dependency)
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

// Mock Contact class since contacts_service is disabled
class Contact {
  final String? displayName;
  final List<Item>? phones;
  final dynamic avatar;
  
  Contact({
    this.displayName,
    this.phones,
    this.avatar,
  });

  // String initials(dynamic name) {
  // if (name.isNotEmpty) {
  //   return name[0];
  // } else {
  //   return ""; // or any default value
  // }
// }
}

class Item {
  final String value;
  
  Item({required this.value});
}
String initials(String name) {
  return name.isNotEmpty
      ? name.trim().split(' ').map((e) => e[0]).take(2).join().toUpperCase()
      : '';
}


class ContactsService {
  static Future<List<Contact>> getContacts({required bool withThumbnails}) async {
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('contacts')
          .where('userId', isEqualTo: FirebaseAuth.instance.currentUser?.uid ?? '')
          .get();

      return snapshot.docs.map((doc) {
        final data = doc.data();
        return Contact(
          displayName: data['name'] ?? 'Unknown',
          phones: [Item(value: data['number'] ?? '')],
          avatar: null,
        );
      }).toList();
    } catch (e) {
      // Return empty list if there's an error
      return <Contact>[];
    }
  }
}