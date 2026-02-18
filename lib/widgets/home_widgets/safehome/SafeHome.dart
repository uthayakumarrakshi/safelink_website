import 'package:first_app/components/PrimaryButton.dart';
import 'package:first_app/db/db_services.dart';
import 'package:first_app/model/contactsm.dart';
import 'package:first_app/utils/flutter_background_services.dart'
    as BackgroundSms;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

import 'package:permission_handler/permission_handler.dart';
import 'package:telephony/telephony.dart';

class SafeHome extends StatefulWidget {
  @override
  State<SafeHome> createState() => _SafeHomeState();
}

class _SafeHomeState extends State<SafeHome> {
  Position? _currentPosition;
  String? _currentAddress;

  Future<void> _sendSms(String phoneNumber, String message) async {
    if (kIsWeb) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Web Demo'),
          content: Text(
            'On a real device, this would send an SMS to $phoneNumber',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('OK'),
            ),
          ],
        ),
      );
      return;
    }

    Fluttertoast.showToast(
      msg: 'SMS functionality is only available on mobile devices',
    );
  }

  Future<bool> _handleLocationPermission() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _showError('Location services are disabled. Please enable them.');
      return false;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        _showError('Location permissions are denied');
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      _showError(
        'Location permissions are permanently denied. Please enable them in app settings.',
      );
      return false;
    }

    return true;
  }

  void _showError(String message) {
    if (kIsWeb) {
      Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.CENTER,
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    }
  }

  Future<void> _getCurrentLocation() async {
    final hasPermission = await _handleLocationPermission();
    if (!hasPermission) return;

    try {
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      setState(() {
        _currentPosition = position;
      });

      await _getAddressFromLatLon();
    } catch (e) {
      _showError('Failed to get location: ${e.toString()}');
    }
  }

  Future<void> _getAddressFromLatLon() async {
    if (_currentPosition == null) return;

    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        _currentPosition!.latitude,
        _currentPosition!.longitude,
      );

      if (placemarks.isNotEmpty) {
        final place = placemarks[0];
        setState(() {
          _currentAddress =
              "${place.locality}, ${place.postalCode}, ${place.street}";
        });
      }
    } catch (e) {
      _showError('Failed to get address: ${e.toString()}');
    }
  }

  void showModelSafeHome(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Share Location'),
        content: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.5,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(_currentAddress ?? 'No location available'),
                SizedBox(height: 20),
                PrimaryButton(
                  title: 'Get Current Location',
                  onPressed: _getCurrentLocation,
                ),
                SizedBox(height: 10),
                PrimaryButton(
                  title: 'Share via SMS',
                  onPressed: () =>
                      _sendSms('015', 'My location: $_currentAddress'),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => showModelSafeHome(context),
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          height: 180,
          width: MediaQuery.of(context).size.width * 0.7,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min, // Added to prevent overflow
                  children: [
                    ListTile(
                      title: Text(
                        "You are safe",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        "Share your location with trusted contacts",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: kIsWeb
                    ? Container(
                        color: Colors.grey[300],
                        width: 120,
                        height: 180,
                        child: Icon(
                          Icons.location_on,
                          size: 50,
                          color: Colors.pink,
                        ),
                      )
                    : Image.asset('route.jpg'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// // // class PrimaryButton extends StatelessWidget {
// // //   final String title;
// // //   final VoidCallback onPressed;
// // //   final bool loading;

// // //   const PrimaryButton({
// // //     required this.title,
// // //     required this.onPressed,
// // //     this.loading = false,
// // //     Key? key,
// // //   }) : super(key: key);

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Container(
// // //       height: 50,
// // //       width: MediaQuery.of(context).size.width * 0.5,
// // //       child: ElevatedButton(
// // //         onPressed: onPressed,
// // //         child: loading
// // //             ? CircularProgressIndicator(color: Colors.white)
// // //             : Text(
// // //                 title,
// // //                 style: TextStyle(fontSize: 17),
// // //               ),
// // //         style: ElevatedButton.styleFrom(
// // //           backgroundColor: Colors.pink,
// // //           shape: RoundedRectangleBorder(
// // //             borderRadius: BorderRadius.circular(30),
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }

// // Replace with your actual imports for DatabaseHelper and TContact
// // import 'your_database_helper_file.dart';
// // class SafeHome extends StatefulWidget {
// //   @override
// //   State<SafeHome> createState() => _SafeHomeState();
// // }

// // class _SafeHomeState extends State<SafeHome> {
// //   Position? _curentPosition;
// //   String? _curentAddress;
// //   LocationPermission? permission;

// //   _isPermissionGranted() async => await Permission.sms.status.isGranted;
// //   _sendSms(String phoneNumber, String message, {int? simSlot}) async {
// //     try {
// //       await BackgroundSms.sendMessage(message);
// //       Fluttertoast.showToast(msg: "Message sent");
// //     } catch (e) {
// //       Fluttertoast.showToast(msg: "Failed to send message: ${e.toString()}");
// //     }
// //   }
  

// //   Future<bool> _handleLocationPermission() async {
// //     bool serviceEnabled;
// //     LocationPermission permission;

// //     serviceEnabled = await Geolocator.isLocationServiceEnabled();
// //     if (!serviceEnabled) {
// //       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
// //           content: Text(
// //               'Location services are disabled. Please enable the services')));
// //       return false;
// //     }
// //     permission = await Geolocator.checkPermission();
// //     if (permission == LocationPermission.denied) {
// //       permission = await Geolocator.requestPermission();
// //       if (permission == LocationPermission.denied) {
// //         ScaffoldMessenger.of(context).showSnackBar(
// //             const SnackBar(content: Text('Location permissions are denied')));
// //         return false;
// //       }
// //     }
// //     if (permission == LocationPermission.deniedForever) {
// //       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
// //           content: Text(
// //               'Location permissions are permanently denied, we cannot request permissions.')));
// //       return false;
// //     }
// //     return true;
// //   }

// //   _getCurrentLocation() async {
// //     final hasPermission = await _handleLocationPermission();
// //     if (!hasPermission) return;
// //     await Geolocator.getCurrentPosition(
// //             desiredAccuracy: LocationAccuracy.high,
// //             forceAndroidLocationManager: true)
// //         .then((Position position) {
// //       setState(() {
// //         _curentPosition = position;
// //         print(_curentPosition!.latitude);
// //         _getAddressFromLatLon();
// //       });
// //     }).catchError((e) {
// //       Fluttertoast.showToast(msg: e.toString());
// //     });
// //   }

// //   _getAddressFromLatLon() async {
// //     try {
// //       List<Placemark> placemarks = await placemarkFromCoordinates(
// //           _curentPosition!.latitude, _curentPosition!.longitude);

// //       Placemark place = placemarks[0];
// //       setState(() {
// //         _curentAddress =
// //             "${place.locality},${place.postalCode},${place.street},";
// //       });
// //     } catch (e) {
// //       Fluttertoast.showToast(msg: e.toString());
// //     }
// //   }

// //   @override
// //   void initState() {
// //     super.initState();

// //     _getCurrentLocation();
// //   }

// //   showModelSafeHome(BuildContext context) {
// //     showModalBottomSheet(
// //       context: context,
// //       builder: (context) {
// //         return Container(
// //           height: MediaQuery.of(context).size.height / 1.4,
// //           child: Padding(
// //             padding: const EdgeInsets.all(14.0),
// //             child: Column(
// //               mainAxisAlignment: MainAxisAlignment.center,
// //               children: [
// //                 Text(
// //                   "SEND YOUR CUURENT LOCATION IMMEDIATELY TO YOU EMERGENCY CONTACTS",
// //                   textAlign: TextAlign.center,
// //                   style: TextStyle(fontSize: 20),
// //                 ),
// //                 SizedBox(height: 10),
// //                 if (_curentPosition != null) Text(_curentAddress!),
// //                 PrimaryButton(
// //                     title: "GET LOCATION",
// //                     onPressed: () {
// //                       _getCurrentLocation();
// //                     }),
// //                 SizedBox(height: 10),
// //                 PrimaryButton(
// //                     title: "SEND ALERT",
// //                     onPressed: () async {
// //                       String recipients = "";
// //                       List<TContact> contactList =
// //                           await DatabaseHelper().getContactList();
// //                       print(contactList.length);
// //                       if (contactList.isEmpty) {
// //                         Fluttertoast.showToast(
// //                             msg: "emergency contact is empty");
// //                       } else {
// //                         String messageBody =
// //                             "https://www.google.com/maps/search/?api=1&query=${_curentPosition!.latitude}%2C${_curentPosition!.longitude}. $_curentAddress";

// //                         if (await _isPermissionGranted()) {
// //                           for (var element in contactList) {
// //                             await _sendSms("${element.number}",
// //                                 "i am in trouble $messageBody");
// //                           }
// //                         } else {
// //                           Fluttertoast.showToast(msg: "SMS permission not granted");
// //                         }
// //                       }
// //                     }),
// //               ],
// //             ),
// //           ),
// //           decoration: BoxDecoration(
// //               color: Colors.white,
// //               borderRadius: BorderRadius.only(
// //                 topLeft: Radius.circular(30),
// //                 topRight: Radius.circular(30),
// //               )),
// //         );
// //       },
// //     );
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return InkWell(
// //       onTap: () => showModelSafeHome(context),
// //       child: Card(
// //         elevation: 5,
// //         shape: RoundedRectangleBorder(
// //           borderRadius: BorderRadius.circular(20),
// //         ),
// //         child: Container(
// //           height: 180,
// //           width: MediaQuery.of(context).size.width * 0.7,
// //           decoration: BoxDecoration(),
// //           child: Row(
// //             children: [
// //               Expanded(
// //                   child: Column(
// //                 children: [
// //                   ListTile(
// //                     title: Text("Send Location"),
// //                     subtitle: Text("Share Location"),
// //                   ),
// //                 ],
// //               )),
// //               ClipRRect(
// //                   borderRadius: BorderRadius.circular(20),
// //                   child: Image.asset('assets/route.jpg')),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // class PrimaryButton extends StatelessWidget {
// //   final String title;
// //   final Function onPressed;
// //   bool loading;
// //   PrimaryButton(
// //       {required this.title, required this.onPressed, this.loading = false});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       height: 50,
// //       width: MediaQuery.of(context).size.width * 0.5,
// //       child: ElevatedButton(
// //         onPressed: () {
// //           onPressed();
// //         },
// //         child: Text(
// //           title,
// //           style: TextStyle(fontSize: 17),
// //         ),
// //         style: ElevatedButton.styleFrom(
// //             backgroundColor: Colors.pink,
// //             shape: RoundedRectangleBorder(
// //                 borderRadius: BorderRadius.circular(30))),
// //       ),
// //     );
// //   }
// // }

// import 'package:first_app/components/fab_bar_bottom.dart';
// import 'package:first_app/model/contactsm.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:geocoding/geocoding.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:telephony/telephony.dart';
// // ignore: depend_on_referenced_packages
// import 'package:background_sms/background_sms.dart';
// class SafeHome extends StatefulWidget {
//   @override
//   State<SafeHome> createState() => _SafeHomeState();
// }

// class _SafeHomeState extends State<SafeHome> {
//   Position? _curentPosition;
//   String? _curentAddress;
//   LocationPermission? permission;

//   _isPermissionGranted() async => await Permission.sms.status.isGranted;
//   _sendSms(String phoneNumber, String message, {int? simSlot}) async {
//     SmsStatus result = await BackgroundSms.sendMessage(
//         phoneNumber: phoneNumber, message: message, simSlot: 1);
//     if (result == SmsStatus.sent) {
//       print("Sent");
//       Fluttertoast.showToast(msg: "send");
//     } else {
//       Fluttertoast.showToast(msg: "failed");
//     }
//   }

//   Future<bool> _handleLocationPermission() async {
//     bool serviceEnabled;
//     LocationPermission permission;

//     serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
//           content: Text(
//               'Location services are disabled. Please enable the services')));
//       return false;
//     }
//     permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text('Location permissions are denied')));
//         return false;
//       }
//     }
//     if (permission == LocationPermission.deniedForever) {
//       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
//           content: Text(
//               'Location permissions are permanently denied, we cannot request permissions.')));
//       return false;
//     }
//     return true;
//   }

//   _getCurrentLocation() async {
//     final hasPermission = await _handleLocationPermission();
//     if (!hasPermission) return;
//     await Geolocator.getCurrentPosition(
//             desiredAccuracy: LocationAccuracy.high,
//             forceAndroidLocationManager: true)
//         .then((Position position) {
//       setState(() {
//         _curentPosition = position;
//         print(_curentPosition!.latitude);
//         _getAddressFromLatLon();
//       });
//     }).catchError((e) {
//       Fluttertoast.showToast(msg: e.toString());
//     });
//   }

//   _getAddressFromLatLon() async {
//     try {
//       List<Placemark> placemarks = await placemarkFromCoordinates(
//           _curentPosition!.latitude, _curentPosition!.longitude);

//       Placemark place = placemarks[0];
//       setState(() {
//         _curentAddress =
//             "${place.locality},${place.postalCode},${place.street},";
//       });
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }

//   @override
//   void initState() {
//     super.initState();

//     _getCurrentLocation();
//   }

//   showModelSafeHome(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       builder: (context) {
//         return Container(
//           height: MediaQuery.of(context).size.height / 1.4,
//           child: Padding(
//             padding: const EdgeInsets.all(14.0),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text(
//                   "SEND YOUR CUURENT LOCATION IMMEDIATELY TO YOU EMERGENCY CONTACTS",
//                   textAlign: TextAlign.center,
//                   style: TextStyle(fontSize: 20),
//                 ),
//                 SizedBox(height: 10),
//                 if (_curentPosition != null) Text(_curentAddress!),
//                 PrimaryButton(
//                     title: "GET LOCATION",
//                     onPressed: () {
//                       _getCurrentLocation();
//                     }),
//                 SizedBox(height: 10),
//                 PrimaryButton(
//                     title: "SEND ALERT",
//                     onPressed: () async {
//                       String recipients = "";
//                       List<TContact> contactList =
//                           await DatabaseHelper().getContactList();
//                       print(contactList.length);
//                       if (contactList.isEmpty) {
//                         Fluttertoast.showToast(
//                             msg: "emergency contact is empty");
//                       } else {
//                         String messageBody =
//                             "https://www.google.com/maps/search/?api=1&query=${_curentPosition!.latitude}%2C${_curentPosition!.longitude}. $_curentAddress";

//                         if (await _isPermissionGranted()) {
//                           contactList.forEach((element) {
//                             _sendSms("${element.number}",
//                                 "i am in trouble $messageBody");
//                           });
//                         } else {
//                           Fluttertoast.showToast(msg: "something wrong");
//                         }
//                       }
//                     }),
//               ],
//             ),
//           ),
//           decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.only(
//                 topLeft: Radius.circular(30),
//                 topRight: Radius.circular(30),
//               )),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: () => showModelSafeHome(context),
//       child: Card(
//         elevation: 5,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(20),
//         ),
//         child: Container(
//           height: 180,
//           width: MediaQuery.of(context).size.width * 0.7,
//           decoration: BoxDecoration(),
//           child: Row(
//             children: [
//               Expanded(
//                   child: Column(
//                 children: [
//                   ListTile(
//                     title: Text("Send Location"),
//                     subtitle: Text("Share Location"),
//                   ),
//                 ],
//               )),
//               ClipRRect(
//                   borderRadius: BorderRadius.circular(20),
//                   child: Image.asset('assets/route.jpg')),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class PrimaryButton extends StatelessWidget {
//   final String title;
//   final Function onPressed;
//   bool loading;
//   PrimaryButton(
//       {required this.title, required this.onPressed, this.loading = false});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 50,
//       width: MediaQuery.of(context).size.width * 0.5,
//       child: ElevatedButton(
//         onPressed: () {
//           onPressed();
//         },
//         child: Text(
//           title,
//           style: TextStyle(fontSize: 17),
//         ),
//         style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.pink,
//             shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(30))),
//       ),
//     );
//   }
// }