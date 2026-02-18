import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:first_app/child/bottom_page.dart';
import 'package:first_app/child/bottom_screens/profile_page.dart';
import 'package:first_app/child/child_login_screen.dart';
import 'package:first_app/parent/parent_register_screen.dart';
import 'package:first_app/components/PrimaryButton.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../utils/constants.dart';
import 'personal_info_page.dart'
    hide ProfilePage, CheckUserStatusBeforeChatOnProfile;

// class ProfileItem {
//   final String? item;
//   final String? title;

//   ProfileItem({this.item, this.title});
// }

// class SettingsPage extends StatefulWidget {
//   const SettingsPage({super.key});

//   @override
//   State<SettingsPage> createState() => _SettingsPageState();
// }

// class _SettingsPageState extends State<SettingsPage> {
//   final List<ProfileItem> _infoItems = [
//     ProfileItem(item: 'personal', title: 'Personal information'),
//     ProfileItem(item: 'settings', title: 'Settings'),
//     ProfileItem(item: 'admin', title: 'Admin Login'),
//     ProfileItem(
//         item: displayName == null ? 'login' : "logout",
//         title: displayName == null ? 'login' : "logout"),
//     // ProfileItem(item: 'logout', title: 'logout'),
//   ];
//   static String? displayName;
//   Future<String?> getName() async {
//     try {
//       FirebaseAuth auth = await FirebaseAuth.instance;

//       var snapshot = await FirebaseFirestore.instance
//           .collection("users")
//           .doc(auth.currentUser!.uid)
//           .get();

//       displayName = snapshot['name'];
//       return displayName;
//     } catch (e) {
//       print('Error getting display name: $e');
//       return null;
//     }
//   }

//   @override
//   void initState() {
//     // getName();
//     super.initState();
//   }

//   void infoButtonOnTap(ProfileItem item) {
//     switch (item.item) {
//       case 'personal':
//         if (displayName == null) {
//           Fluttertoast.showToast(msg: "Please login first to see information");
//         } else {
//           goTo(context, ProfilePage());
//         }
//         // Navigator.pushNamed(context, PersonalInfoPage.id);
//         break;
//       case 'settings':
//         // Navigator.pushNamed(context, VehicleInfoPage.id);
//         break;
//       // transfer ammount
//       case 'admin':
//         // Navigator.pushNamed(context, VehicleInfoPage.id);

//         break;
//       case 'login':
//         goTo(context, CheckUserStatusBeforeChatOnProfile());

//         break;
//       case 'about':
//         // _launchUrl();
//         break;
//       case 'logout':
//         logout();
//         break;

//       default:
//         break;
//     }
//   }

//   logout() async {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: Text("Are you sure you want to logout "),
//           actions: [
//             PrimaryButton(
//                 title: "Confirm",
//                 onPressed: () async {
//                   try {
//                     await FirebaseAuth.instance.signOut();
//                     setState(() {
//                       displayName == null;
//                     });
//                     goTo(context, BottomPage());
//                   } on FirebaseAuthException catch (e) {
//                     dialogueBox(context, e.toString());
//                   }
//                 }),
//             Center(
//               child: TextButton(
//                   child: Text("Cancel"),
//                   onPressed: () {
//                     Navigator.pop(context);
//                   }),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: Padding(
//           padding: const EdgeInsets.all(12.0),
//           child: Column(
//             children: [
//               SizedBox(height: 30),
//               CircleAvatar(radius: 60),
//               SizedBox(height: 30),
//               FutureBuilder(
//                 future: getName(),
//                 builder: (BuildContext context, AsyncSnapshot snapshot) {
//                   _infoItems;
//                   if (snapshot.connectionState == ConnectionState.waiting) {
//                     return Center(child: CircularProgressIndicator());
//                   } else if (snapshot.hasError) {
//                     return Center(child: Text('Error: ${snapshot.error}'));
//                   } else {
//                     return displayName == null
//                         ? Text("Data")
//                         : Text(displayName!);
//                   }
//                 },
//               ),
//               // displayName == null ? Text("Data") : Text(displayName!),
//               SizedBox(height: 30),
//               Flexible(
//                 child: ListView.separated(
//                   itemBuilder: (BuildContext context, int index) {
//                     return GestureDetector(
//                       onTap: () {
//                         infoButtonOnTap(_infoItems[index]);
//                       },
//                       child: Container(
//                         decoration: BoxDecoration(
//                             color: Colors.pink,
//                             borderRadius: BorderRadius.circular(10)),
//                         padding: EdgeInsets.all(14.0),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: <Widget>[
//                             Text(
//                               _infoItems[index].title!,
//                               style:
//                                   TextStyle(fontSize: 16, color: Colors.white),
//                             ),
//                             Icon(
//                               Icons.navigate_next,
//                               size: 20,
//                               color: Colors.white,
//                             )
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                   separatorBuilder: (context, index) {
//                     return SizedBox(height: 10.0);
//                   },
//                   itemCount: _infoItems.length,
//                   // shrinkWrap: true,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget title() {
//     return Padding(
//       padding: const EdgeInsets.all(8.0),
//       child: ListTile(
//         shape: StadiumBorder(),
//         tileColor: Colors.pinkAccent,
//         title: Text("data"),
//         trailing: Icon(Icons.navigate_next_outlined),
//       ),
//     );
//   }
// }
// class ProfileItem {
//   final String? item;
//   final String? title;
//   final IconData? icon;

//   ProfileItem({this.item, this.title, this.icon});
// }

// class SettingsPage extends StatefulWidget {
//   const SettingsPage({super.key});

//   @override
//   State<SettingsPage> createState() => _SettingsPageState();
// }

// class _SettingsPageState extends State<SettingsPage> {
//   String? displayName;
//   String? profilePic;
//   bool _isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _loadUserData();
//   }

//   Future<void> _loadUserData() async {
//     try {
//       final user = FirebaseAuth.instance.currentUser;
//       if (user != null) {
//         var snapshot = await FirebaseFirestore.instance
//             .collection("users")
//             .doc(user.uid)
//             .get();

//         if (snapshot.exists && mounted) {
//           setState(() {
//             displayName = snapshot['name'];
//             profilePic = snapshot['profilePic'];
//             _isLoading = false;
//           });
//         } else if (mounted) {
//           setState(() {
//             _isLoading = false;
//           });
//         }
//       } else if (mounted) {
//         setState(() {
//           _isLoading = false;
//         });
//       }
//     } catch (e) {
//       print('Error getting display name: $e');
//       if (mounted) {
//         setState(() {
//           _isLoading = false;
//         });
//       }
//     }
//   }

//   void _handleItemTap(String item) {
//     switch (item) {
//       case 'personal':
//         if (displayName == null) {
//           Fluttertoast.showToast(msg: "Please login first to see information");
//           goTo(context, CheckUserStatusBeforeChatOnProfile());
//         } else {
//           goTo(context, ProfilePage());
//         }
//         break;
//       case 'profile':
//         if (displayName == null) {
//           Fluttertoast.showToast(msg: "Please login first");
//           goTo(context, CheckUserStatusBeforeChatOnProfile());
//         } else {
//           goTo(context, ProfilePage());
//         }
//         break;
//       case 'admin':
//         // Navigate to parent registration as admin login
//         goTo(context, RegisterParentScreen());
//         break;
//       case 'login':
//         goTo(context, CheckUserStatusBeforeChatOnProfile());
//         break;
//       case 'logout':
//         _showLogoutDialog();
//         break;
//       default:
//         break;
//     }
//   }

//   void _showLogoutDialog() {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: Text("Are you sure you want to logout?"),
//           actions: [
//             PrimaryButton(
//               title: "Confirm",
//               onPressed: () async {
//                 try {
//                   await FirebaseAuth.instance.signOut();
//                   if (mounted) {
//                     Navigator.pop(context);
//                     goTo(context, BottomPage());
//                   }
//                 } on FirebaseAuthException catch (e) {
//                   if (mounted) {
//                     dialogueBox(context, e.toString());
//                   }
//                 }
//               },
//             ),
//             TextButton(
//               child: Text("Cancel"),
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//             ),
//           ],
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: _isLoading
//             ? Center(child: CircularProgressIndicator())
//             : Padding(
//                 padding: const EdgeInsets.all(12.0),
//                 child: Column(
//                   children: [
//                     SizedBox(height: 30),
//                     // Profile Avatar
//                     CircleAvatar(
//                       radius: 60,
//                       backgroundColor: Colors.pink,
//                       backgroundImage:
//                           profilePic != null && profilePic!.startsWith('http')
//                           ? NetworkImage(profilePic!)
//                           : null,
//                       child:
//                           profilePic == null || !profilePic!.startsWith('http')
//                           ? Icon(Icons.person, size: 60, color: Colors.white)
//                           : null,
//                     ),
//                     SizedBox(height: 20),
//                     // User name or guest text
//                     Text(
//                       displayName ?? "Guest User",
//                       style: TextStyle(
//                         fontSize: 22,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     if (displayName != null)
//                       Text(
//                         "Logged in",
//                         style: TextStyle(fontSize: 14, color: Colors.green),
//                       )
//                     else
//                       Text(
//                         "Not logged in",
//                         style: TextStyle(fontSize: 14, color: Colors.grey),
//                       ),
//                     SizedBox(height: 30),
//                     // Menu Items
//                     Flexible(
//                       child: ListView(
//                         children: [
//                           _buildMenuItem(
//                             icon: Icons.person,
//                             title: "Profile",
//                             onTap: () => _handleItemTap('profile'),
//                           ),
//                           _buildMenuItem(
//                             icon: Icons.info,
//                             title: "Personal Information",
//                             onTap: () => _handleItemTap('personal'),
//                           ),
//                           _buildMenuItem(
//                             icon: Icons.admin_panel_settings,
//                             title: "Admin Login",
//                             onTap: () => _handleItemTap('admin'),
//                           ),
//                           if (displayName == null)
//                             _buildMenuItem(
//                               icon: Icons.login,
//                               title: "Login",
//                               onTap: () => _handleItemTap('login'),
//                             )
//                           else
//                             _buildMenuItem(
//                               icon: Icons.logout,
//                               title: "Logout",
//                               onTap: () => _handleItemTap('logout'),
//                               isDestructive: true,
//                             ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//       ),
//     );
//   }

//   Widget _buildMenuItem({
//     required IconData icon,
//     required String title,
//     required VoidCallback onTap,
//     bool isDestructive = false,
//   }) {
//     return Card(
//       margin: EdgeInsets.only(bottom: 10),
//       child: ListTile(
//         leading: Icon(icon, color: isDestructive ? Colors.red : Colors.pink),
//         title: Text(
//           title,
//           style: TextStyle(
//             color: isDestructive ? Colors.red : Colors.black,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//         trailing: Icon(
//           Icons.navigate_next,
//           color: isDestructive ? Colors.red : Colors.grey,
//         ),
//         onTap: onTap,
//       ),
//     );
//   }
// }



// // import 'package:first_app/child/bottom_screens/iot_settings_page.dart';
// // import 'package:first_app/db/share_pref.dart';
// // import 'package:first_app/model/user_model.dart';
// // import 'package:flutter/material.dart';
// // import 'package:image_picker/image_picker.dart';
// // import 'dart:io';

class ProfileItem {
  final String? item;
  final String? title;

  ProfileItem({this.item, this.title});
}

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  List<ProfileItem> _infoItems = [
    ProfileItem(item: 'personal', title: 'Personal information'),
    ProfileItem(item: 'settings', title: 'Settings'),
    ProfileItem(item: 'admin', title: 'Admin Login'),
    ProfileItem(
        item: displayName == null ? 'login' : "logout",
        title: displayName == null ? 'login' : "logout"),
    // ProfileItem(item: 'logout', title: 'logout'),
  ];
  static String? displayName;
  Future<String?> getName() async {
    try {
      FirebaseAuth auth = await FirebaseAuth.instance;

      var snapshot = await FirebaseFirestore.instance
          .collection("users")
          .doc(auth.currentUser!.uid)
          .get();

      displayName = snapshot['name'];
      return displayName;
    } catch (e) {
      print('Error getting display name: $e');
      return null;
    }
  }

  @override
  void initState() {
    // getName();
    super.initState();
  }

  void infoButtonOnTap(ProfileItem item) {
    switch (item.item) {
      case 'personal':
        if (displayName == null) {
          Fluttertoast.showToast(msg: "Please login first to see information");
        } else {
          goTo(context, ProfilePage());
        }
        // Navigator.pushNamed(context, PersonalInfoPage.id);
        break;
      case 'settings':
        // Navigator.pushNamed(context, VehicleInfoPage.id);
        break;
      // transfer ammount
      case 'admin':
        // Navigator.pushNamed(context, VehicleInfoPage.id);

        break;
      case 'login':
        goTo(context, CheckUserStatusBeforeChatOnProfile());

        break;
      case 'about':
        // _launchUrl();
        break;
      case 'logout':
        logout();
        break;

      default:
        break;
    }
  }

  logout() async {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Are you sure you want to logout "),
          actions: [
            PrimaryButton(
                title: "Confirm",
                onPressed: () async {
                  try {
                    await FirebaseAuth.instance.signOut();
                    setState(() {
                      displayName == null;
                    });
                    goTo(context, BottomPage());
                  } on FirebaseAuthException catch (e) {
                    dialogueBox(context, e.toString());
                  }
                }),
            Center(
              child: TextButton(
                  child: Text("Cancel"),
                  onPressed: () {
                    Navigator.pop(context);
                  }),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              SizedBox(height: 30),
              CircleAvatar(radius: 60),
              SizedBox(height: 30),
              FutureBuilder(
                future: getName(),
                builder: (BuildContext context, AsyncSnapshot snapshot) {
                  _infoItems;
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  } else {
                    return displayName == null
                        ? Text("Data")
                        : Text(displayName!);
                  }
                },
              ),
              // displayName == null ? Text("Data") : Text(displayName!),
              SizedBox(height: 30),
              Flexible(
                child: ListView.separated(
                  itemBuilder: (BuildContext context, int index) {
                    return GestureDetector(
                      onTap: () {
                        infoButtonOnTap(_infoItems[index]);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                            color: Colors.pink,
                            borderRadius: BorderRadius.circular(10)),
                        padding: EdgeInsets.all(14.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Text(
                              _infoItems[index].title!,
                              style:
                                  TextStyle(fontSize: 16, color: Colors.white),
                            ),
                            Icon(
                              Icons.navigate_next,
                              size: 20,
                              color: Colors.white,
                            )
                          ],
                        ),
                      ),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(height: 10.0);
                  },
                  itemCount: _infoItems.length,
                  // shrinkWrap: true,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget title() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListTile(
        shape: StadiumBorder(),
        tileColor: Colors.pinkAccent,
        title: Text("data"),
        trailing: Icon(Icons.navigate_next_outlined),
      ),
    );
  }
}