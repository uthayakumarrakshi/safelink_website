// import 'dart:math';
// import 'package:first_app/db/db_services.dart';
// import 'package:first_app/model/contactsm.dart';
// import 'package:first_app/widgets/home_widgets/CustomCarouel.dart';
// import 'package:first_app/widgets/home_widgets/custom_appBar.dart';
// import 'package:first_app/widgets/home_widgets/emergencies/SafeHome.dart';
// import 'package:first_app/widgets/home_widgets/emergency.dart';
// import 'package:first_app/widgets/home_widgets/safehome/SafeHome.dart';
// import 'package:first_app/widgets/live_safe.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:geocoding/geocoding.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:permission_handler/permission_handler.dart';

// class HomeScreen extends StatefulWidget {
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   // const HomeScreen({super.key});
//   int qIndex = 0;
//   Position? _curentPosition;
//   String? _curentAddress;
//   LocationPermission? permission;
//   _getPermission() async => await [Permission.sms].request();
//   _isPermissionGranted() async => await Permission.sms.status.isGranted;
//   // _sendSms(String phoneNumber, String message, {int? simSlot}) async {
//   //   SmsStatus result = await BackgroundSms.sendMessage(
//   //       phoneNumber: phoneNumber, message: message, simSlot: 1);
//   //   if (result == SmsStatus.sent) {
//   //     print("Sent");
//   //     Fluttertoast.showToast(msg: "send");
//   //   } else {
//   //     Fluttertoast.showToast(msg: "failed");
//   //   }
//   // }
//   String _currentCity = "";
//   checkLocationPermission() async {
//     bool permissionGranted = await _requestLocationPermission();
//     setState(() {
//       _locationPermissionGranted = permissionGranted;
//     });

//     if (_locationPermissionGranted) {
//       _getCurrentCity();
//     }
//   }

//   void _getCurrentCity() async {
//     try {
//       Position position = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high,
//       );
//       List<Placemark> placemarks = await placemarkFromCoordinates(
//         position.latitude,
//         position.longitude,
//       );

//       if (placemarks.isNotEmpty) {
//         Placemark placemark = placemarks[0];
//         setState(() {
//           _currentCity = placemark.locality ?? 'Unknown';
//         });
//         print(_currentCity);
//       }
//     } catch (e) {
//       print('Error getting current city: $e');
//     }
//   }

//   bool _locationPermissionGranted = false;
//   Future<bool> _requestLocationPermission() async {
//     var status = await Permission.location.request();
//     return status == PermissionStatus.granted;
//   }

//   void _getCurrentLocation() async {
//     try {
//       Position position = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high,
//       );
//       print('Current Location: $position');
//       _getCurrentAddress();
//       // Handle the obtained location as needed
//     } catch (e) {
//       print('Error getting current location: $e');
//     }
//   }

//   String currentCity = '';

//   _getCurrentAddress() async {
//     try {
//       List<Placemark> placemarks = await placemarkFromCoordinates(
//         _curentPosition!.latitude,
//         _curentPosition!.longitude,
//       );

//       Placemark place = placemarks[0];
//       setState(() {
//         _curentAddress =
//             "${place.locality},${place.postalCode},${place.street},";
//         print(_curentAddress);
//       });
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }

//   getRandomQuote() {
//     Random random = Random();
//     setState(() {
//       qIndex = random.nextInt(6);
//     });
//   }

//   getAndSendSms() async {
//     List<TContact> contactList = await DatabaseHelper().getContactList();

//     String messageBody =
//         "https://maps.google.com/?daddr=${_curentPosition!.latitude},${_curentPosition!.longitude}";
//     if (await _isPermissionGranted()) {
//       contactList.forEach((element) {
//         // _sendSms("${element.number}", "i am in trouble $messageBody");
//       });
//     } else {
//       Fluttertoast.showToast(msg: "something wrong");
//     }
//   }

//   @override
//   void initState() {
//     getRandomQuote();
//     super.initState();
//     _getPermission();
//     // _getCurrentLocation();

//     ////// shake feature ///

//     // To close: detector.stopListening();
//     // ShakeDetector.waitForStart() waits for user to call detector.startListening();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Column(
//             children: [
//               SizedBox(
//                 height: 10,
//                 child: Container(color: Colors.grey.shade100),
//               ),
//               SizedBox(height: 5),
//               CustomAppBar(
//                 quoteIndex: qIndex,
//                 onTap: () {
//                   getRandomQuote();
//                 },
//               ),
//               SizedBox(height: 5),
//               Expanded(
//                 child: ListView(
//                   shrinkWrap: true,
//                   children: [
//                     SizedBox(height: 10),
//                     Container(
//                       decoration: BoxDecoration(
//                         color: Colors.grey.shade100,
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.all(12.0),
//                         child: Column(
//                           children: [
//                             Row(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 CircleAvatar(
//                                   child: Icon(Icons.flight_takeoff_outlined),
//                                   backgroundColor: Colors.grey.shade300,
//                                 ),
//                                 SizedBox(width: 5),
//                                 Column(
//                                   mainAxisAlignment: MainAxisAlignment.start,
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     _locationPermissionGranted == false
//                                         ? Text(
//                                             "Turn on location services.",
//                                             style: TextStyle(
//                                               fontWeight: FontWeight.bold,
//                                             ),
//                                           )
//                                         : Text("Location enabled"),
//                                     SizedBox(height: 5),
//                                     _currentCity.isEmpty
//                                         ? Text(
//                                             "please enable locations for a better \nexperiences.",
//                                             maxLines: 2,
//                                             style: TextStyle(),
//                                           )
//                                         : Text("Current City $_currentCity"),
//                                     SizedBox(height: 5),
//                                     Align(
//                                       alignment: Alignment.centerLeft,
//                                       child: _locationPermissionGranted == true
//                                           ? SizedBox()
//                                           : MaterialButton(
//                                               onPressed: () async {
//                                                 checkLocationPermission();
//                                               },
//                                               color: Colors.grey.shade100,
//                                               shape: StadiumBorder(),
//                                               child: Text(
//                                                 "Enable location",
//                                                 style: TextStyle(
//                                                   color: Colors.black,
//                                                 ),
//                                               ),
//                                             ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     Align(
//                       alignment: Alignment.center,
//                       child: Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Text(
//                           "Explore your power",
//                           style: TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ),
//                     CustomCarouel(),
//                     SizedBox(height: 10),
//                     Align(
//                       alignment: Alignment.center,
//                       child: Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Text(
//                           "Before Emergency Dial Me",
//                           style: TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: 10),
//                     Emergency(),
//                     SizedBox(height: 10),
//                     Align(
//                       alignment: Alignment.center,
//                       child: Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Text(
//                           "Explore LiveSafe",
//                           style: TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: 10),
//                     LiveSafe(),
//                     SafeHome(),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }



import 'dart:math';
import 'package:first_app/db/db_services.dart';
import 'package:first_app/model/contactsm.dart';
import 'package:first_app/widgets/home_widgets/CustomCarouel.dart';
import 'package:first_app/widgets/home_widgets/custom_appBar.dart';
import 'package:first_app/widgets/home_widgets/emergencies/SafeHome.dart';
import 'package:first_app/widgets/home_widgets/emergency.dart';
import 'package:first_app/widgets/home_widgets/safehome/SafeHome.dart';
import 'package:first_app/widgets/live_safe.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int qIndex = 0;
  Position? _curentPosition;
  String? _curentAddress;
  LocationPermission? permission;
  String _currentCity = "";
  bool _locationPermissionGranted = false;

  @override
  void initState() {
    getRandomQuote();
    super.initState();
    _getPermission();
  }

  _getPermission() async => await [Permission.sms].request();
  
  _isPermissionGranted() async => await Permission.sms.status.isGranted;

  void checkLocationPermission() async {
    bool permissionGranted = await _requestLocationPermission();
    setState(() {
      _locationPermissionGranted = permissionGranted;
    });

    if (_locationPermissionGranted) {
      _getCurrentCity();
      _getCurrentLocation();
    }
  }

  Future<bool> _requestLocationPermission() async {
    var status = await Permission.location.request();
    return status == PermissionStatus.granted;
  }

  void _getCurrentCity() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark placemark = placemarks[0];
        setState(() {
          _currentCity = placemark.locality ?? 'Unknown';
        });
        print(_currentCity);
      }
    } catch (e) {
      print('Error getting current city: $e');
    }
  }

  void _getCurrentLocation() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      setState(() {
        _curentPosition = position;
      });
      print('Current Location: $position');
      _getCurrentAddress();
    } catch (e) {
      print('Error getting current location: $e');
    }
  }

  _getCurrentAddress() async {
    if (_curentPosition == null) return;
    
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        _curentPosition!.latitude,
        _curentPosition!.longitude,
      );

      Placemark place = placemarks[0];
      setState(() {
        _curentAddress = "${place.locality},${place.postalCode},${place.street}";
        print(_curentAddress);
      });
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }

  void getRandomQuote() {
    Random random = Random();
    setState(() {
      qIndex = random.nextInt(6);
    });
  }

  Future<void> getAndSendSms() async {
    if (_curentPosition == null) {
      Fluttertoast.showToast(msg: "Location not available");
      return;
    }

    List<TContact> contactList = await DatabaseHelper().getContactList();

    String messageBody =
        "https://maps.google.com/?daddr=${_curentPosition!.latitude},${_curentPosition!.longitude}";
    
    if (await _isPermissionGranted()) {
      contactList.forEach((element) {
        // _sendSms("${element.number}", "i am in trouble $messageBody");
      });
    } else {
      Fluttertoast.showToast(msg: "something wrong");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              // Top divider
              Container(
                height: 10,
                color: Colors.grey.shade100,
              ),
              
              const SizedBox(height: 5),
              
              // Custom App Bar
              CustomAppBar(
                quoteIndex: qIndex,
                onTap: () {
                  getRandomQuote();
                },
              ),
              
              const SizedBox(height: 5),
              
              // Main scrollable content
              Expanded(
                child: ListView(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  children: [
                    const SizedBox(height: 10),
                    
                    // Location Status Card
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CircleAvatar(
                                  child: const Icon(Icons.location_on),
                                  backgroundColor: Colors.grey.shade300,
                                ),
                                const SizedBox(width: 5),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        _locationPermissionGranted == false
                                            ? "Turn on location services."
                                            : "Location enabled",
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        _currentCity.isEmpty
                                            ? "Please enable location for a better experience."
                                            : "Current City: $_currentCity",
                                        maxLines: 2,
                                      ),
                                      const SizedBox(height: 5),
                                      if (!_locationPermissionGranted)
                                        MaterialButton(
                                          onPressed: checkLocationPermission,
                                          color: Colors.grey.shade100,
                                          shape: const StadiumBorder(),
                                          child: const Text(
                                            "Enable location",
                                            style: TextStyle(color: Colors.black),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    
                    // Explore your power section
                    const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Center(
                        child: Text(
                          "Explore your power",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    
                    // Custom Carousel
                    const CustomCarouel(),
                    
                    const SizedBox(height: 10),
                    
                    // Before Emergency section
                    const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Center(
                        child: Text(
                          "Before Emergency Dial Me",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 10),
                    
                    // Emergency widget
                    const Emergency(),
                    
                    const SizedBox(height: 10),
                    
                    // Explore LiveSafe section
                    const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Center(
                        child: Text(
                          "Explore LiveSafe",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 10),
                    
                    // LiveSafe widget
                    const LiveSafe(),
                    
                    // SafeHome widget - Choose ONE of these:
                    
                    // Option 1: If using from home_widgets/safehome
                    SafeHome(), // Make sure this is the correct widget name
                    
                    // Option 2: If using from emergencies folder
                    // const emergencies.SafeHome(),
                    
                    // Add extra space at the bottom
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
