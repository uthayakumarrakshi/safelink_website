// import 'package:flutter/foundation.dart';
// import 'package:first_app/db/db_services.dart';
// import 'package:first_app/model/contactsm.dart';
// import 'package:first_app/utils/constants.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';

// // For mobile - use contacts_service package
// import 'package:contacts_service/contacts_service.dart' as mobileContacts;
// import 'package:permission_handler/permission_handler.dart';

// // For web - use Firestore-based contacts
// import 'package:first_app/web/contacts_service_web.dart'
//     show Contact, ContactsService, Item;

// // Import text field component
// import 'package:first_app/components/custome_textfield.dart';

// class ContactsPage extends StatefulWidget {
//   const ContactsPage({Key? key}) : super(key: key);

//   @override
//   State<ContactsPage> createState() => _ContactsPageState();
// }

// class _ContactsPageState extends State<ContactsPage>
//     with SingleTickerProviderStateMixin {
//   List<Contact> contacts = [];
//   List<Contact> contactsFiltered = [];
//   late DatabaseHelper _databaseHelper;

//   TextEditingController searchController = TextEditingController();

//   // Controllers for manual entry form
//   TextEditingController nameController = TextEditingController();
//   TextEditingController phoneController = TextEditingController();

//   // Form key for validation
//   final _formKey = GlobalKey<FormState>();

//   // Tab controller for switching between search and manual entry
//   late TabController _tabController;

//   bool _isLoading = true;
//   String _errorMessage = "";

//   @override
//   void initState() {
//     super.initState();
//     _tabController = new TabController(length: 2, vsync: this);
//     _databaseHelper = DatabaseHelper();
//     _initContacts();
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     searchController.dispose();
//     nameController.dispose();
//     phoneController.dispose();
//     super.dispose();
//   }

//   String flattenPhoneNumber(String phoneStr) {
//     return phoneStr.replaceAllMapped(RegExp(r'^(\+)|\D'), (Match m) {
//       return m[0] == "+" ? "+" : "";
//     });
//   }

//   void filterContact() {
//     List<Contact> _contacts = [];
//     _contacts.addAll(contacts);
//     if (searchController.text.isNotEmpty) {
//       _contacts.retainWhere((element) {
//         String searchTerm = searchController.text.toLowerCase();
//         String searchTermFlattren = flattenPhoneNumber(searchTerm);
//         String contactName = element.displayName ?? "";
//         bool nameMatch = contactName.toLowerCase().contains(searchTerm);
//         if (nameMatch == true) {
//           return true;
//         }
//         if (searchTermFlattren.isEmpty) {
//           return false;
//         }

//         if (element.phones != null && element.phones!.isNotEmpty) {
//           var phone = element.phones!.firstWhere((p) {
//             String phnFlattered = flattenPhoneNumber(p.value ?? "");
//             return phnFlattered.contains(searchTermFlattren);
//           }, orElse: () => Item(value: ""));
//           return phone.value != null && phone.value!.isNotEmpty;
//         }
//         return false;
//       });
//     }
//     setState(() {
//       contactsFiltered = _contacts;
//     });
//   }

//   Future<void> _initContacts() async {
//     try {
//       if (kIsWeb) {
//         // Web: Load contacts from Firestore
//         await _loadWebContacts();
//       } else {
//         // Mobile: Request permissions and load contacts
//         await _loadMobileContacts();
//       }
//     } catch (e) {
//       setState(() {
//         _errorMessage = "Error loading contacts: ${e.toString()}";
//         _isLoading = false;
//       });
//     }
//   }

//   Future<void> _loadWebContacts() async {
//     // Use the web contacts service that fetches from Firestore
//     List<Contact> _contacts = await ContactsService.getContacts(
//       withThumbnails: false,
//     );
//     setState(() {
//       contacts = _contacts;
//       _isLoading = false;
//     });
//     searchController.addListener(() {
//       filterContact();
//     });
//   }

//   Future<void> _loadMobileContacts() async {
//     PermissionStatus permissionStatus = await getContactsPermissions();
//     if (permissionStatus == PermissionStatus.granted) {
//       List<mobileContacts.Contact> _contacts = await mobileContacts
//           .ContactsService.getContacts(withThumbnails: false);

//       // Convert mobile contacts to our web Contact format
//       List<Contact> convertedContacts = _contacts
//           .map(
//             (c) => Contact(
//               displayName: c.displayName,
//               phones: c.phones?.map((p) => Item(value: p.value ?? "")).toList(),
//               avatar: c.avatar,
//             ),
//           )
//           .toList();

//       setState(() {
//         contacts = convertedContacts;
//         _isLoading = false;
//       });
//       searchController.addListener(() {
//         filterContact();
//       });
//     } else {
//       handInvaliedPermissions(permissionStatus);
//     }
//   }

//   Future<PermissionStatus> getContactsPermissions() async {
//     PermissionStatus permission = await Permission.contacts.status;
//     if (permission != PermissionStatus.granted &&
//         permission != PermissionStatus.permanentlyDenied) {
//       PermissionStatus permissionStatus = await Permission.contacts.request();
//       return permissionStatus;
//     } else {
//       return permission;
//     }
//   }

//   void handInvaliedPermissions(PermissionStatus permissionStatus) {
//     setState(() {
//       _isLoading = false;
//       if (permissionStatus == PermissionStatus.denied) {
//         _errorMessage = "Access to contacts denied by the user";
//       } else if (permissionStatus == PermissionStatus.permanentlyDenied) {
//         _errorMessage = "Contacts permission permanently denied";
//       }
//     });
//   }

//   // Method to add contact manually from form
//   Future<void> _addContactManually() async {
//     if (_formKey.currentState!.validate()) {
//       String name = nameController.text.trim();
//       String phone = phoneController.text.trim();

//       // Add the contact and wait for it to complete
//       _addContact(TContact(phone, name));

//       // Clear the form after contact is added
//       nameController.clear();
//       phoneController.clear();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     bool isSearchIng = searchController.text.isNotEmpty;
//     bool listItemExit = (contactsFiltered.length > 0 || contacts.length > 0);

//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Add Trusted Contact"),
//         bottom: TabBar(
//           controller: _tabController,
//           tabs: [
//             Tab(text: "Search Contacts", icon: Icon(Icons.search)),
//             Tab(text: "Add Manually", icon: Icon(Icons.person_add)),
//           ],
//         ),
//       ),
//       body: _isLoading
//           ? Center(child: CircularProgressIndicator())
//           : _errorMessage.isNotEmpty
//           ? Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(Icons.error_outline, size: 48, color: Colors.red),
//                   SizedBox(height: 16),
//                   Text(_errorMessage, textAlign: TextAlign.center),
//                   SizedBox(height: 16),
//                   ElevatedButton(
//                     onPressed: () {
//                       setState(() {
//                         _errorMessage = "";
//                         _isLoading = true;
//                       });
//                       _initContacts();
//                     },
//                     child: Text("Retry"),
//                   ),
//                 ],
//               ),
//             )
//           : TabBarView(
//               controller: _tabController,
//               children: [
//                 // Tab 1: Search Contacts from device
//                 SafeArea(
//                   child: Column(
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: TextField(
//                           autofocus: true,
//                           controller: searchController,
//                           decoration: InputDecoration(
//                             labelText: "Search contact",
//                             prefixIcon: Icon(Icons.search),
//                           ),
//                         ),
//                       ),
//                       listItemExit == true
//                           ? Expanded(
//                               child: ListView.builder(
//                                 itemCount: isSearchIng == true
//                                     ? contactsFiltered.length
//                                     : contacts.length,
//                                 itemBuilder: (BuildContext context, int index) {
//                                   Contact contact = isSearchIng == true
//                                       ? contactsFiltered[index]
//                                       : contacts[index];

//                                   return ListTile(
//                                     title: Text(
//                                       contact.displayName ?? "No name",
//                                     ),
//                                     leading:
//                                         contact.avatar != null &&
//                                             (contact.avatar as List<int>)
//                                                 .isNotEmpty
//                                         ? CircleAvatar(
//                                             backgroundColor: kColorRed,
//                                             backgroundImage: MemoryImage(
//                                               contact.avatar as Uint8List,
//                                             ),
//                                           )
//                                         : CircleAvatar(
//                                             backgroundColor: kColorRed,
//                                             child: Text(
//                                               _getInitials(
//                                                 contact.displayName ?? "",
//                                               ),
//                                             ),
//                                           ),
//                                     onTap: () {
//                                       if (contact.phones != null &&
//                                           contact.phones!.isNotEmpty) {
//                                         final String phoneNum =
//                                             contact.phones!.first.value;
//                                         final String name =
//                                             contact.displayName ?? "Unknown";
//                                         if (phoneNum.isNotEmpty) {
//                                           _addContact(TContact(phoneNum, name));
//                                         } else {
//                                           Fluttertoast.showToast(
//                                             msg: "No phone number available",
//                                           );
//                                         }
//                                       } else {
//                                         Fluttertoast.showToast(
//                                           msg:
//                                               "No phone number for this contact",
//                                         );
//                                       }
//                                     },
//                                   );
//                                 },
//                               ),
//                             )
//                           : Expanded(
//                               child: Center(
//                                 child: Text(
//                                   isSearchIng
//                                       ? "No contacts found"
//                                       : "No contacts available",
//                                 ),
//                               ),
//                             ),
//                     ],
//                   ),
//                 ),
//                 // Tab 2: Add Contact Manually
//                 SafeArea(
//                   child: Padding(
//                     padding: const EdgeInsets.all(16.0),
//                     child: Form(
//                       key: _formKey,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.stretch,
//                         children: [
//                           SizedBox(height: 20),
//                           Text(
//                             "Enter Contact Details",
//                             style: TextStyle(
//                               fontSize: 20,
//                               fontWeight: FontWeight.bold,
//                             ),
//                             textAlign: TextAlign.center,
//                           ),
//                           SizedBox(height: 30),
//                           CustomTextField(
//                             controller: nameController,
//                             hintText: "Enter name",
//                             prefix: Icon(Icons.person),
//                             validate: (value) {
//                               if (value == null || value.isEmpty) {
//                                 return "Please enter a name";
//                               }
//                               return null;
//                             },
//                           ),
//                           SizedBox(height: 16),
//                           CustomTextField(
//                             controller: phoneController,
//                             hintText: "Enter phone number",
//                             prefix: Icon(Icons.phone),
//                             keyboardtype: TextInputType.phone,
//                             validate: (value) {
//                               if (value == null || value.isEmpty) {
//                                 return "Please enter a phone number";
//                               }
//                               return null;
//                             },
//                           ),
//                           SizedBox(height: 30),
//                           ElevatedButton(
//                             onPressed: _addContactManually,
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: kColorRed,
//                               padding: EdgeInsets.symmetric(vertical: 16),
//                             ),
//                             child: Text(
//                               "Add Contact",
//                               style: TextStyle(
//                                 fontSize: 16,
//                                 color: Colors.white,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//     );
//   }

//   String _getInitials(String name) {
//     if (name.isEmpty) return "";
//     List<String> parts = name.trim().split(' ');
//     if (parts.length >= 2) {
//       return "${parts[0][0]}${parts[1][0]}".toUpperCase();
//     }
//     return name[0].toUpperCase();
//   }

//   void _addContact(TContact newContact) async {
//     int result = await _databaseHelper.insertContact(newContact);
//     if (result != 0) {
//       Fluttertoast.showToast(msg: "Contact added successfully");
//     } else {
//       Fluttertoast.showToast(msg: "Failed to add contacts");
//     }
//     if (mounted) {
//       Navigator.of(context).pop(true);
//     }
//   }
// }




import 'package:first_app/components/PrimaryButton.dart';
import 'package:first_app/contactsm.dart';
import 'package:first_app/hive_service.dart';
import 'package:first_app/model/contactsm.dart';
import 'package:first_app/services/hive_service.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ContactsPage extends StatefulWidget {
  const ContactsPage({super.key});

  @override
  State<ContactsPage> createState() => _ContactsPageState();
}

class _ContactsPageState extends State<ContactsPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  
  List<TContact> allContacts = [];
  List<TContact> filteredContacts = [];
  bool isSearching = false;
  bool showManualAdd = false;

  @override
  void initState() {
    super.initState();
    loadDeviceContacts();
  }

  Future<void> loadDeviceContacts() async {
    // For now, using empty list
    // You can implement device contacts loading here if needed
    setState(() {
      allContacts = [];
      filteredContacts = [];
    });
  }

  Future<void> addManualContact() async {
    String name = nameController.text.trim();
    String phone = phoneController.text.trim();

    if (name.isEmpty || phone.isEmpty) {
      Fluttertoast.showToast(msg: "Please fill all fields");
      return;
    }

    if (phone.length < 10) {
      Fluttertoast.showToast(msg: "Please enter a valid phone number");
      return;
    }

    try {
      TContact newContact = TContact(
        name: name,
        number: phone,
      );
      
      await HiveService.addContact(newContact);
      
      nameController.clear();
      phoneController.clear();
      
      setState(() {
        showManualAdd = false;
      });
      
      Navigator.pop(context, true);
    } catch (e) {
      print("Error adding contact: $e");
      Fluttertoast.showToast(msg: "Error adding contact");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Contacts'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.deepPurple.shade50, Colors.white],
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      const Text(
                        'Add Contact',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: PrimaryButton(
                              title: "Search Contacts",
                              onPressed: () {
                                setState(() {
                                  isSearching = true;
                                  showManualAdd = false;
                                });
                              },
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: PrimaryButton(
                              title: "Add Manually",
                              onPressed: () {
                                setState(() {
                                  showManualAdd = true;
                                  isSearching = false;
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            if (isSearching)
              Expanded(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search contacts...',
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                        onChanged: (value) {
                          setState(() {
                            if (value.isEmpty) {
                              filteredContacts = [];
                            } else {
                              filteredContacts = allContacts
                                  .where((contact) =>
                                      contact.name
                                          .toLowerCase()
                                          .contains(value.toLowerCase()) ||
                                      contact.number.contains(value))
                                  .toList();
                            }
                          });
                        },
                      ),
                    ),
                    Expanded(
                      child: filteredContacts.isEmpty
                          ? const Center(
                              child: Text('No contacts found'),
                            )
                          : ListView.builder(
                              itemCount: filteredContacts.length,
                              itemBuilder: (context, index) {
                                final contact = filteredContacts[index];
                                return Card(
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 4,
                                  ),
                                  child: ListTile(
                                    title: Text(contact.name),
                                    subtitle: Text(contact.number),
                                    trailing: IconButton(
                                      icon: const Icon(
                                        Icons.add_circle,
                                        color: Colors.green,
                                      ),
                                      onPressed: () async {
                                        try {
                                          await HiveService.addContact(
                                            TContact(
                                              name: contact.name,
                                              number: contact.number,
                                            ),
                                          );
                                          Navigator.pop(context, true);
                                        } catch (e) {
                                          Fluttertoast.showToast(
                                              msg: "Error adding contact");
                                        }
                                      },
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),

            if (showManualAdd)
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Text(
                            'Add Contact Manually',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 20),
                          TextField(
                            controller: nameController,
                            decoration: InputDecoration(
                              labelText: 'Name',
                              hintText: 'Enter contact name',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              prefixIcon: const Icon(Icons.person),
                            ),
                          ),
                          const SizedBox(height: 16),
                          TextField(
                            controller: phoneController,
                            keyboardType: TextInputType.phone,
                            decoration: InputDecoration(
                              labelText: 'Phone Number',
                              hintText: 'Enter phone number',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              prefixIcon: const Icon(Icons.phone),
                            ),
                          ),
                          const SizedBox(height: 24),
                          PrimaryButton(
                            title: "Save Contact",
                            onPressed: addManualContact,
                          ),
                          const SizedBox(height: 10),
                          TextButton(
                            onPressed: () {
                              setState(() {
                                showManualAdd = false;
                                nameController.clear();
                                phoneController.clear();
                              });
                            },
                            child: const Text('Cancel'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

            if (!isSearching && !showManualAdd)
              const Expanded(
                child: Center(
                  child: Text(
                    'Choose an option above to add contacts',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }
}
