import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

import 'package:first_app/child/bottom_page.dart';

import 'package:first_app/child/child_login_screen.dart';
import 'package:first_app/components/PrimaryButton.dart';
import 'package:first_app/components/custome_textfield.dart';
import 'package:first_app/utils/constants.dart';
import 'package:first_app/widgets/home_widgets/emergencies/SafeHome.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:uuid/uuid.dart';
import 'package:image_picker/image_picker.dart';

// // Check user status before showing profile
// class CheckUserStatusBeforeChatOnProfile extends StatelessWidget {
//   const CheckUserStatusBeforeChatOnProfile({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder<User?>(
//       stream: FirebaseAuth.instance.authStateChanges(),
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return const Center(child: CircularProgressIndicator());
//         } else {
//           if (snapshot.hasData) {
//             return const ProfilePage();
//           } else {
//             Fluttertoast.showToast(msg: 'Please login first');
//             return LoginScreen();
//           }
//         }
//       },
//     );
//   }
// }

// class ProfilePage extends StatefulWidget {
//   const ProfilePage({super.key});

//   @override
//   State<ProfilePage> createState() => _ProfilePageState();
// }

// class _ProfilePageState extends State<ProfilePage> {
//   TextEditingController nameC = TextEditingController();
//   TextEditingController guardianEmailC = TextEditingController();
//   TextEditingController childEmailC = TextEditingController();
//   TextEditingController phoneC = TextEditingController();

//   final key = GlobalKey<FormState>();
//   String? id;
//   String? profilePic;
//   String? downloadUrl;
//   bool isSaving = false;

//   // Get user data from Firestore
//   getDate() async {
//     final user = FirebaseAuth.instance.currentUser;
//     if (user == null) {
//       Fluttertoast.showToast(msg: 'User not logged in');
//       return;
//     }

//     try {
//       final snapshot = await FirebaseFirestore.instance
//           .collection('users')
//           .where('id', isEqualTo: user.uid)
//           .get();

//       if (snapshot.docs.isNotEmpty) {
//         setState(() {
//           nameC.text = snapshot.docs.first['name'] ?? 'Guest';
//           childEmailC.text = snapshot.docs.first['childEmail'] ?? '';
//           guardianEmailC.text = snapshot.docs.first['guardiantEmail'] ?? '';
//           phoneC.text = snapshot.docs.first['phone'] ?? '';
//           id = snapshot.docs.first.id;
//           profilePic = snapshot.docs.first['profilePic'];
//         });
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }

//   @override
//   void initState() {
//     super.initState();
//     getDate();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(),
//       body: isSaving
//           ? const Center(
//               child: CircularProgressIndicator(
//                 backgroundColor: Colors.pink,
//               ),
//             )
//           : SafeArea(
//               child: Padding(
//                 padding: const EdgeInsets.all(18.0),
//                 child: Center(
//                   child: Form(
//                     key: key,
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: [
//                         const Text(
//                           "UPDATE YOUR PROFILE",
//                           style: TextStyle(fontSize: 25),
//                         ),
//                         const SizedBox(height: 15),
//                         GestureDetector(
//                           onTap: () async {
//                             final pickedImage = await ImagePicker().pickImage(
//                               source: ImageSource.gallery,
//                               imageQuality: 50,
//                             );
//                             if (pickedImage != null) {
//                               setState(() {
//                                 profilePic = pickedImage.path;
//                               });
//                             }
//                           },
//                           child: Container(
//                             child: profilePic == null
//                                 ? const CircleAvatar(
//                                     backgroundColor: Colors.deepPurple,
//                                     radius: 80,
//                                     child: Center(
//                                       child: Icon(Icons.add_a_photo, size: 50),
//                                     ),
//                                   )
//                                 : profilePic!.contains('http')
//                                     ? CircleAvatar(
//                                         backgroundColor: Colors.deepPurple,
//                                         radius: 80,
//                                         backgroundImage:
//                                             NetworkImage(profilePic!),
//                                       )
//                                     : CircleAvatar(
//                                         backgroundColor: Colors.deepPurple,
//                                         radius: 80,
//                                         backgroundImage:
//                                             FileImage(File(profilePic!)),
//                                       ),
//                           ),
//                         ),
//                         CustomTextField(
//                           controller: nameC,
//                           hintText: nameC.text.isEmpty
//                               ? 'Enter your name'
//                               : nameC.text,
//                           validate: (v) {
//                             if (v == null || v.isEmpty) {
//                               return 'Please enter your updated name';
//                             }
//                             return null;
//                           },
//                         ),
//                         const SizedBox(height: 10),
//                         CustomTextField(
//                           controller: childEmailC,
//                           hintText: "Child email",
//                           readOnly: true,
//                           validate: (v) {
//                             if (v == null || v.isEmpty) {
//                               return 'Please enter child email';
//                             }
//                             return null;
//                           },
//                         ),
//                         const SizedBox(height: 10),
//                         CustomTextField(
//                           controller: guardianEmailC,
//                           hintText: "Parent email",
//                           readOnly: true,
//                           validate: (v) {
//                             if (v == null || v.isEmpty) {
//                               return 'Please enter parent email';
//                             }
//                             return null;
//                           },
//                         ),
//                         const SizedBox(height: 10),
//                         CustomTextField(
//                           controller: phoneC,
//                           hintText: "Phone number",
//                           readOnly: true,
//                           validate: (v) {
//                             if (v == null || v.isEmpty) {
//                               return 'Please enter phone number';
//                             }
//                             return null;
//                           },
//                         ),
//                         const SizedBox(height: 25),
//                         PrimaryButton(
//                           title: "UPDATE",
//                           onPressed: () async {
//                             if (key.currentState!.validate()) {
//                               SystemChannels.textInput
//                                   .invokeMethod('TextInput.hide');
//                               if (profilePic == null) {
//                                 Fluttertoast.showToast(
//                                     msg: 'Please select profile picture');
//                               } else {
//                                 await update();
//                               }
//                             }
//                           },
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//     );
//   }

//   Future<String?> uploadImage(String filePath) async {
//     try {
//       final fileName = const Uuid().v4();
//       final Reference fbStorage =
//           FirebaseStorage.instance.ref('profile').child(fileName);
//       final UploadTask uploadTask = fbStorage.putFile(File(filePath));
//       await uploadTask.whenComplete(() async {
//         downloadUrl = await fbStorage.getDownloadURL();
//       });
//       return downloadUrl;
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//       return null;
//     }
//   }

//   Future<void> update() async {
//     final user = FirebaseAuth.instance.currentUser;
//     if (user == null) {
//       Fluttertoast.showToast(msg: 'User not logged in');
//       return;
//     }

//     setState(() {
//       isSaving = true;
//     });

//     await uploadImage(profilePic!);
//     if (downloadUrl != null) {
//       Map<String, dynamic> data = {
//         'name': nameC.text,
//         'profilePic': downloadUrl,
//       };
//       await FirebaseFirestore.instance
//           .collection('users')
//           .doc(user.uid)
//           .update(data);
//     }

//     setState(() {
//       isSaving = false;
//     });

//     goTo(context, const BottomPage());
//   }
// }

class CheckUserStatusBeforeChatOnProfile extends StatelessWidget {
  const CheckUserStatusBeforeChatOnProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator();
        } else {
          if (snapshot.hasData) {
            return ProfilePage();
          } else {
            Fluttertoast.showToast(msg: 'please login first');
            return LoginScreen();
          }
        }
      },
    );
  }
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  TextEditingController nameC = TextEditingController();
  TextEditingController guardianEmailC = TextEditingController();
  TextEditingController childEmailC = TextEditingController();
  TextEditingController phoneC = TextEditingController();

  final key = GlobalKey<FormState>();
  String? id;
  String? profilePic;
  String? downloadUrl;
  bool isSaving = false;
  getDate() async {
    await FirebaseFirestore.instance
        .collection('users')
        .where('id', isEqualTo: FirebaseAuth.instance.currentUser!.uid)
        .get()
        .then((value) {
      setState(() {
        nameC.text = value.docs.first['name'];
        childEmailC.text = value.docs.first['childEmail'];
        guardianEmailC.text = value.docs.first['guardiantEmail'];
        phoneC.text = value.docs.first['phone'];
        id = value.docs.first.id;
        profilePic = value.docs.first['profilePic'];
      });
    });
  }

  @override
  void initState() {
    super.initState();
    getDate();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: isSaving == true
          ? Center(
              child: CircularProgressIndicator(
              backgroundColor: Colors.pink,
            ))
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Center(
                  child: Form(
                      key: key,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(
                            "UPDATE YOUR PROFILE",
                            style: TextStyle(fontSize: 25),
                          ),
                          SizedBox(height: 15),
                          GestureDetector(
                            onTap: () async {
                              final XFile? pickImage = await ImagePicker()
                                  .pickImage(
                                      source: ImageSource.gallery,
                                      imageQuality: 50);
                              if (pickImage != null) {
                                setState(() {
                                  profilePic = pickImage.path;
                                });
                              }
                            },
                            child: Container(
                              child: profilePic == null
                                  ? CircleAvatar(
                                      backgroundColor: Colors.deepPurple,
                                      radius: 80,
                                      child: Center(
                                          child: Image.asset(
                                        'assets/add_pic.png',
                                        height: 80,
                                        width: 80,
                                      )),
                                    )
                                  : profilePic!.contains('http')
                                      ? CircleAvatar(
                                          backgroundColor: Colors.deepPurple,
                                          radius: 80,
                                          backgroundImage:
                                              NetworkImage(profilePic!),
                                        )
                                      : CircleAvatar(
                                          backgroundColor: Colors.deepPurple,
                                          radius: 80,
                                          backgroundImage:
                                              FileImage(File(profilePic!))),
                            ),
                          ),
                          CustomTextField(
                            controller: nameC,
                            hintText: nameC.text,
                            validate: (v) {
                              if (v!.isEmpty) {
                                return 'please enter your updated name';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 10),
                          CustomTextField(
                            controller: childEmailC,
                            hintText: "child email",
                            readOnly: true,
                            validate: (v) {
                              if (v!.isEmpty) {
                                return 'please enter your updated name';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 10),
                          CustomTextField(
                            controller: guardianEmailC,
                            hintText: "parent email",
                            readOnly: true,
                            validate: (v) {
                              if (v!.isEmpty) {
                                return 'please enter your updated name';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 10),
                          CustomTextField(
                            controller: phoneC,
                            hintText: "Phone number",
                            readOnly: true,
                            validate: (v) {
                              if (v!.isEmpty) {
                                return 'please enter your updated name';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 25),
                          PrimaryButton(
                              title: "UPDATE",
                              onPressed: () async {
                                if (key.currentState!.validate()) {
                                  SystemChannels.textInput
                                      .invokeMethod('TextInput.hide');
                                  profilePic == null
                                      ? Fluttertoast.showToast(
                                          msg: 'please select profile picture')
                                      : update();
                                }
                              })
                        ],
                      )),
                ),
              ),
            ),
    );
  }

  Future<String?> uploadImage(String filePath) async {
    try {
      final filenName = Uuid().v4();
      final Reference fbStorage =
          FirebaseStorage.instance.ref('profile').child(filenName);
      final UploadTask uploadTask = fbStorage.putFile(File(filePath));
      await uploadTask.then((p0) async {
        downloadUrl = await fbStorage.getDownloadURL();
      });
      return downloadUrl;
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }

  update() async {
    setState(() {
      isSaving = true;
    });
    uploadImage(profilePic!).then((value) {
      Map<String, dynamic> data = {
        'name': nameC.text,
        'profilePic': downloadUrl,
      };
      FirebaseFirestore.instance
          .collection('users')
          .doc(FirebaseAuth.instance.currentUser!.uid)
          .update(data);
      setState(() {
        isSaving = false;
        goTo(context, BottomPage());
      });
    });
  }
}