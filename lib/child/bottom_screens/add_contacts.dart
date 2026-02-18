// import 'dart:math';
// import 'package:first_app/child/bottom_screens/contacts_page.dart';
// import 'package:first_app/components/PrimaryButton.dart';
// import 'package:first_app/db/db_services.dart';
// import 'package:first_app/model/contactsm.dart';
// import 'package:first_app/widgets/home_widgets/CustomCarouel.dart';
// import 'package:first_app/widgets/home_widgets/custom_appBar.dart';
// import 'package:first_app/widgets/home_widgets/emergency.dart';
// import 'package:first_app/widgets/home_widgets/safehome/SafeHome.dart';
// import 'package:first_app/widgets/live_safe.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/foundation.dart' show kIsWeb; // Added for Web check
// import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:geocoding/geocoding.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:sqflite/sqflite.dart';

// class AddContactsPage extends StatefulWidget {
//   const AddContactsPage({super.key});

//   @override
//   State<AddContactsPage> createState() => _AddContactsPageState();
// }

// class _AddContactsPageState extends State<AddContactsPage> {
//   DatabaseHelper databasehelper = DatabaseHelper();
//   List<TContact>? contactList;
//   int count = 0;

//   void showList() {
//     Future<Database> dbFuture = databasehelper.initializeDatabase();
//     dbFuture.then((database) {
//       Future<List<TContact>> contactListFuture = databasehelper
//           .getContactList();
//       contactListFuture.then((value) {
//         setState(() {
//           this.contactList = value;
//           this.count = value.length;
//         });
//       });
//     });
//   }

//   void deleteContact(TContact contact) async {
//     int result = await databasehelper.deleteContact(contact.id);
//     if (result != 0) {
//       Fluttertoast.showToast(msg: "contact removed succesfully");
//       showList();
//     }
//   }

//   @override
//   void initState() {
//     WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
//       showList();
//     });

//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (contactList == null) {
//       contactList = [];
//     }
//     return SafeArea(
//       child: Container(
//         padding: EdgeInsets.all(12),
//         child: Column(
//           children: [
//             PrimaryButton(
//               title: "Add Trusted Contacts",
//               onPressed: () async {
//                 final result = await Navigator.push<bool>(
//                   context,
//                   MaterialPageRoute(builder: (context) => ContactsPage()),
//                 );
//                 // Always refresh the list when returning from ContactsPage
//                 // This ensures contacts added via search or manual entry are shown
//                 showList();
//               },
//             ),
//             Expanded(
//               child: ListView.builder(
//                 // shrinkWrap: true,
//                 itemCount: count,
//                 itemBuilder: (BuildContext context, int index) {
//                   return Card(
//                     child: Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: ListTile(
//                         title: Text(contactList![index].name),
//                         trailing: Container(
//                           width: 100,
//                           child: Row(
//                             children: [
//                               IconButton(
//                                 onPressed: () async {
//                                   await FlutterPhoneDirectCaller.callNumber(
//                                     contactList![index].number,
//                                   );
//                                 },
//                                 icon: Icon(Icons.call, color: Colors.red),
//                               ),
//                               IconButton(
//                                 onPressed: () {
//                                   deleteContact(contactList![index]);
//                                 },
//                                 icon: Icon(Icons.delete, color: Colors.red),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:first_app/child/bottom_screens/contacts_page.dart';
import 'package:first_app/components/PrimaryButton.dart';
import 'package:first_app/contactsm.dart';
import 'package:first_app/hive_service.dart';
import 'package:first_app/model/contactsm.dart';
import 'package:first_app/services/hive_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:fluttertoast/fluttertoast.dart';

class AddContactsPage extends StatefulWidget {
  const AddContactsPage({super.key});

  @override
  State<AddContactsPage> createState() => _AddContactsPageState();
}

class _AddContactsPageState extends State<AddContactsPage> {
  List<TContact> contactList = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadContacts();
  }

  Future<void> loadContacts() async {
    setState(() {
      isLoading = true;
    });
    
    try {
      List<TContact> contacts = HiveService.getAllContacts();
      setState(() {
        contactList = contacts;
        isLoading = false;
      });
    } catch (e) {
      print("Error loading contacts: $e");
      setState(() {
        isLoading = false;
      });
      Fluttertoast.showToast(msg: "Error loading contacts");
    }
  }

  Future<void> deleteContact(TContact contact) async {
    try {
      await HiveService.deleteContact(contact.id!);
      await loadContacts(); // Reload after deletion
    } catch (e) {
      print("Error deleting contact: $e");
      Fluttertoast.showToast(msg: "Error deleting contact");
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            PrimaryButton(
              title: "Add Trusted Contacts",
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ContactsPage(),
                  ),
                );
                
                if (result != null && result == true) {
                  await loadContacts();
                }
              },
            ),
            const SizedBox(height: 10),
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : contactList.isEmpty
                      ? const Center(
                          child: Text(
                            "No contacts added yet.\nTap 'Add Trusted Contacts' to add one.",
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 16),
                          ),
                        )
                      : ListView.builder(
                          itemCount: contactList.length,
                          itemBuilder: (BuildContext context, int index) {
                            final contact = contactList[index];
                            return Card(
                              elevation: 2,
                              margin: const EdgeInsets.symmetric(vertical: 4),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: ListTile(
                                  title: Text(
                                    contact.name,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  subtitle: Text(
                                    contact.number,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  trailing: Container(
                                    width: 100,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        IconButton(
                                          onPressed: () async {
                                            try {
                                              await FlutterPhoneDirectCaller
                                                  .callNumber(contact.number);
                                            } catch (e) {
                                              Fluttertoast.showToast(
                                                msg: "Could not make call",
                                              );
                                            }
                                          },
                                          icon: const Icon(
                                            Icons.call,
                                            color: Colors.green,
                                          ),
                                        ),
                                        IconButton(
                                          onPressed: () {
                                            _showDeleteConfirmation(contact);
                                          },
                                          icon: const Icon(
                                            Icons.delete,
                                            color: Colors.red,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteConfirmation(TContact contact) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Contact'),
          content: Text('Are you sure you want to delete ${contact.name}?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                deleteContact(contact);
              },
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }
}