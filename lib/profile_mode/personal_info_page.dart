
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:first_app/child/child_login_screen.dart';
import 'package:first_app/components/PrimaryButton.dart';
import 'package:first_app/components/custome_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

// class CheckUserStatusBeforeChatOnProfile extends StatelessWidget {
//   const CheckUserStatusBeforeChatOnProfile({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder<User?>(
//       stream: FirebaseAuth.instance.authStateChanges(),
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return const CircularProgressIndicator();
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
//   final TextEditingController nameC = TextEditingController();
//   final TextEditingController guardianEmailC = TextEditingController();
//   final TextEditingController childEmailC = TextEditingController();
//   final TextEditingController phoneC = TextEditingController();

//   final GlobalKey<FormState> key = GlobalKey<FormState>();
//   String? id;
//   String? profilePic;
//   Uint8List? imageBytes;
//   bool isSaving = false;

//   Future<void> getData() async {
//     try {
//       final snapshot = await FirebaseFirestore.instance
//           .collection('users')
//           .where('id', isEqualTo: FirebaseAuth.instance.currentUser!.uid)
//           .get();

//       if (snapshot.docs.isNotEmpty) {
//         final doc = snapshot.docs.first;
//         setState(() {
//           nameC.text = doc['name'];
//           childEmailC.text = doc['childEmail'];
//           guardianEmailC.text = doc['guardiantEmail'];
//           phoneC.text = doc['phone'];
//           id = doc.id;
//           profilePic = doc['profilePic'];
//         });
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: 'Error loading profile: $e');
//     }
//   }

//   @override
//   void initState() {
//     super.initState();
//     getData();
//   }

//   Future<void> pickImage() async {
//     try {
//       final XFile? pickedFile = await ImagePicker().pickImage(
//         source: ImageSource.gallery,
//         imageQuality: 50,
//       );

//       if (pickedFile != null) {
//         if (kIsWeb) {
//           final bytes = await pickedFile.readAsBytes();
//           setState(() {
//             imageBytes = bytes;
//             profilePic = pickedFile.name;
//           });
//         } else {
//           setState(() {
//             profilePic = pickedFile.path;
//           });
//         }
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: 'Error picking image: $e');
//     }
//   }

//   Future<String?> uploadImage() async {
//     try {
//       final fileName = const Uuid().v4();
//       final Reference fbStorage =
//           FirebaseStorage.instance.ref('profile').child(fileName);

//       if (kIsWeb && imageBytes != null) {
//         await fbStorage.putData(imageBytes!);
//       } else if (profilePic != null && !profilePic!.startsWith('http')) {
//         await fbStorage.putFile(File(profilePic!));
//       } else {
//         return profilePic;
//       }

//       return await fbStorage.getDownloadURL();
//     } catch (e) {
//       Fluttertoast.showToast(msg: 'Error uploading image: $e');
//       return null;
//     }
//   }

//   Future<void> updateProfile() async {
//     if (!key.currentState!.validate()) return;
//     if (profilePic == null || profilePic!.isEmpty) {
//       Fluttertoast.showToast(msg: 'Please select profile picture');
//       return;
//     }

//     setState(() => isSaving = true);
//     SystemChannels.textInput.invokeMethod('TextInput.hide');

//     try {
//       final downloadUrl = await uploadImage();
//       if (downloadUrl == null) return;

//       await FirebaseFirestore.instance
//           .collection('users')
//           .doc(FirebaseAuth.instance.currentUser!.uid)
//           .update({
//         'name': nameC.text,
//         'profilePic': downloadUrl,
//       });

//       Fluttertoast.showToast(msg: 'Profile updated successfully');
//       // Navigate to next screen if needed
//     } catch (e) {
//       Fluttertoast.showToast(msg: 'Error updating profile: $e');
//     } finally {
//       setState(() => isSaving = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(),
//       body: isSaving
//           ? const Center(child: CircularProgressIndicator())
//           : SafeArea(
//               child: Padding(
//                 padding: const EdgeInsets.all(18.0),
//                 child: Center(
//                   child: Form(
//                     key: key,
//                     child: SingleChildScrollView(
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                         children: [
//                           const Text(
//                             "UPDATE YOUR PROFILE",
//                             style: TextStyle(fontSize: 25),
//                           ),
//                           const SizedBox(height: 15),
//                           GestureDetector(
//                             onTap: pickImage,
//                             child: CircleAvatar(
//                               radius: 80,
//                               backgroundColor: Colors.deepPurple,
//                               backgroundImage: _getBackgroundImage(),
//                               child: profilePic == null
//                                   ? Center(
//                                       child: Image.asset(
//                                         'assets/add_pic.png',
//                                         height: 80,
//                                         width: 80,
//                                       ),
//                                     )
//                                   : null,
//                             ),
//                           ),
//                           const SizedBox(height: 20),
//                           CustomTextField(
//                             controller: nameC,
//                             hintText: 'Name',
//                             validate: (v) =>
//                                 v!.isEmpty ? 'Please enter your name' : null,
//                           ),
//                           const SizedBox(height: 10),
//                           CustomTextField(
//                             controller: childEmailC,
//                             hintText: "Child email",
//                             readOnly: true,
//                           ),
//                           const SizedBox(height: 10),
//                           CustomTextField(
//                             controller: guardianEmailC,
//                             hintText: "Parent email",
//                             readOnly: true,
//                           ),
//                           const SizedBox(height: 10),
//                           CustomTextField(
//                             controller: phoneC,
//                             hintText: "Phone number",
//                             readOnly: true,
//                           ),
//                           const SizedBox(height: 25),
//                           PrimaryButton(
//                             title: "UPDATE",
//                             onPressed: updateProfile,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//     );
//   }

//   ImageProvider? _getBackgroundImage() {
//     if (profilePic == null) return null;
//     if (profilePic!.startsWith('http')) {
//       return NetworkImage(profilePic!);
//     } else if (kIsWeb && imageBytes != null) {
//       return MemoryImage(imageBytes!);
//     } else if (!profilePic!.startsWith('http')) {
//       return FileImage(File(profilePic!));
//     }
//     return null;
//   }
// }

// // Your existing CustomTextField and PrimaryButton widgets remain the same
class PersonalInfoPage extends StatefulWidget {
  const PersonalInfoPage({super.key});

  @override
  State<PersonalInfoPage> createState() => _PersonalInfoPageState();
}

class _PersonalInfoPageState extends State<PersonalInfoPage> {
  String? profilePic;
  String? downloadUrl;
  bool isSaving = false;
  Future<UserProfile> getUserProfile(String uid) async {
    DocumentSnapshot<Map<String, dynamic>> snapshot =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();

    profilePic = snapshot['profilePic'];

    return UserProfile(
      uid: uid,
      name: snapshot['name'],
      childemail: snapshot['childEmail'],
      guardiantEmail: snapshot['guardiantEmail'],
      phone: snapshot['phone'],
      profilePicture: snapshot['profilePic'] ?? "",
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: FutureBuilder<UserProfile>(
          future: getUserProfile(
              'qKKpFGFkGFRNRR3zG61ws08oBi22'), // Replace 'user_id' with the actual user ID
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            } else {
              return PersonalInfoPageUi(userProfile: snapshot.data!);
            }
          },
        ),
      ),
    );
  }

  Widget PersonalInfoPageUi({required UserProfile userProfile}) {
    return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () async {
                final XFile? pickImage = await ImagePicker()
                    .pickImage(source: ImageSource.gallery, imageQuality: 50);
                if (pickImage != null) {
                  setState(() {
                    profilePic = pickImage.path;
                  });
                }
              },
              child: Container(
                child: profilePic == null
                    ? Center(
                        child: CircleAvatar(
                          backgroundColor: Colors.deepPurple,
                          radius: 80,
                          child: Center(
                              child: Image.asset(
                            'assets/add_pic.png',
                            height: 80,
                            width: 80,
                            fit: BoxFit.cover,
                          )),
                        ),
                      )
                    : profilePic!.contains('http')
                        ? Center(
                            child: ClipOval(
                              child: Container(
                                width: 160.0, // 2 times the radius
                                height: 160.0, // 2 times the radius
                                color: Colors.deepPurple,
                                child: CircleAvatar(
                                  radius: 80,
                                  backgroundImage: NetworkImage(profilePic!),
                                ),
                              ),
                            ),
                          )
                        : Center(
                            child: CircleAvatar(
                                backgroundColor: Colors.deepPurple,
                                radius: 80,
                                backgroundImage: FileImage(File(profilePic!))),
                          ),
              ),
            ),
            SizedBox(height: 16),
            Center(
              child: Text(
                '${userProfile.name}',
                style: TextStyle(fontSize: 20),
              ),
            ),
            SizedBox(height: 8),
            Divider(),
            SizedBox(height: 8),
            Text(
              'Child Email: ${userProfile.childemail}',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 8),
            Text(
              'Parent Email: ${userProfile.guardiantEmail}',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 8),
            Text(
              'Phone: ${userProfile.phone}',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ));
  }
}

class UserProfile {
  final String uid;
  final String name;
  final String phone;

  final String childemail;
  final String guardiantEmail;

  final String profilePicture;

  UserProfile({
    required this.uid,
    required this.name,
    required this.phone,
    required this.childemail,
    required this.guardiantEmail,
    required this.profilePicture,
  });
}