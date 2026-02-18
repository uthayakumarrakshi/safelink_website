// import 'package:flutter/material.dart';
// import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
// import 'package:flutter/foundation.dart';
// import 'package:url_launcher/url_launcher.dart';

// // class PoliceEmergency extends StatelessWidget {
// //   const PoliceEmergency({super.key});

// //   Future<void> _callNumber(String number) async {
// //     if (!kIsWeb) {
// //       // For Android/iOS
// //       await FlutterPhoneDirectCaller.callNumber(number);
// //     } else {
// //       // For Web
// //       final Uri telUri = Uri(scheme: 'tel', path: number);
// //       if (!await launchUrl(telUri)) {
// //         if (kDebugMode) {
// //           print("Could not launch dialer for $number");
// //         }
// //       }
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: const EdgeInsets.only(left: 7.0, bottom: 3),
// //       child: Card(
// //         elevation: 5,
// //         shape: RoundedRectangleBorder(
// //           borderRadius: BorderRadius.circular(20),
// //         ),
// //         child: InkWell(
// //           onTap: () => _callNumber('119'), // FIX: no dashes or spaces
// //           child: Container(
// //             height: 180,
// //             width: MediaQuery.of(context).size.width * 0.7,
// //             decoration: BoxDecoration(
// //               borderRadius: BorderRadius.circular(20),
// //               gradient: const LinearGradient(
// //                 begin: Alignment.topLeft,
// //                 end: Alignment.bottomRight,
// //                 colors: [
// //                   Color.fromARGB(255, 55, 0, 254),
// //                   Color.fromRGBO(154, 92, 171, 1),
// //                   Color.fromARGB(255, 65, 153, 226),
// //                 ],
// //               ),
// //             ),
// //             child: Padding(
// //               padding: const EdgeInsets.all(8.0),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   CircleAvatar(
// //                     radius: 25,
// //                     backgroundColor: Colors.white.withOpacity(0.5),
// //                     child: Image.asset('alert.png'),
// //                   ),
// //                   Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //                       Text(
// //                         'Active Emergency',
// //                         style: TextStyle(
// //                           color: Colors.white,
// //                           fontWeight: FontWeight.bold,
// //                           fontSize: MediaQuery.of(context).size.width * 0.06,
// //                         ),
// //                       ),
// //                       Text(
// //                         'Call 015 for emergencies',
// //                         style: TextStyle(
// //                           color: Colors.white,
// //                           fontSize: MediaQuery.of(context).size.width * 0.025,
// //                         ),
// //                       ),
// //                       Container(
// //                         height: 30,
// //                         width: 80,
// //                         decoration: BoxDecoration(
// //                           color: Colors.white,
// //                           borderRadius: BorderRadius.circular(20),
// //                         ),
// //                         child: Center(
// //                           child: Text(
// //                             '015', // FIX: no dashes
// //                             style: TextStyle(
// //                               color: const Color.fromARGB(255, 68, 51, 220),
// //                               fontWeight: FontWeight.bold,
// //                               fontSize:
// //                                   MediaQuery.of(context).size.width * 0.025,
// //                             ),
// //                           ),
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
// class PoliceEmergency extends StatelessWidget {
//   _callNumber(String number) async {
//     await FlutterPhoneDirectCaller.callNumber(number);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 10.0, bottom: 5),
//       child: Card(
//         elevation: 5,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(20),
//         ),
//         child: InkWell(
//           onTap: () => _callNumber('15'),
//           child: Container(
//             height: 180,
//             width: MediaQuery.of(context).size.width * 0.7,
//             decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(20),
//                 gradient: LinearGradient(
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                   colors: [
//                     Color(0xFFFD8080),
//                     Color(0xFFFB8580),
//                     Color(0xFFFBD079),
//                   ],
//                 )),
//             child: Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   CircleAvatar(
//                     radius: 25,
//                     backgroundColor: Colors.white.withOpacity(0.5),
//                     child: Image.asset('assets/alert.png'),
//                   ),
//                   Expanded(
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'Active Emergency',
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontWeight: FontWeight.bold,
//                             fontSize: MediaQuery.of(context).size.width * 0.06,
//                           ),
//                         ),
//                         Text(
//                           'call 0-1-5 for emergencies',
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontSize: MediaQuery.of(context).size.width * 0.045,
//                           ),
//                         ),
//                         Container(
//                           height: 30,
//                           width: 80,
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(20),
//                           ),
//                           child: Center(
//                             child: Text(
//                               '0-1-5',
//                               style: TextStyle(
//                                 color: Colors.red[300],
//                                 fontWeight: FontWeight.bold,
//                                 fontSize:
//                                     MediaQuery.of(context).size.width * 0.055,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   )
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
// import 'package:flutter/foundation.dart';
// import 'package:url_launcher/url_launcher.dart';

// class PoliceEmergency extends StatelessWidget {
//   Future<void> _callNumber(String number) async {
//     if (!kIsWeb) {
//       await FlutterPhoneDirectCaller.callNumber(number);
//     } else {
//       final Uri telUri = Uri(scheme: 'tel', path: number);
//       if (!await launchUrl(telUri)) {
//         if (kDebugMode) {
//           print("Could not launch dialer for $number");
//         }
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 10.0, bottom: 5),
//       child: Card(
//         elevation: 5,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//         child: InkWell(
//           onTap: () => _callNumber('15'),
//           child: Container(
//             height: 180,
//             width: MediaQuery.of(context).size.width * 0.7,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(20),
//               gradient: LinearGradient(
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//                 colors: [
//                   Color(0xFFFD8080),
//                   Color(0xFFFB8580),
//                   Color(0xFFFBD079),
//                 ],
//               ),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   CircleAvatar(
//                     radius: 25,
//                     backgroundColor: Colors.white.withOpacity(0.5),
//                     child: Image.asset('assets/police-badge.png'),
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     'Police',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                       fontSize: MediaQuery.of(context).size.width * 0.06,
//                     ),
//                   ),
//                   Text(
//                     'In case of police emergency call',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: MediaQuery.of(context).size.width * 0.045,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Container(
//                     height: 30,
//                     width: 80,
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: Center(
//                       child: Text(
//                         '1-5',
//                         style: TextStyle(
//                           color: Colors.red[300],
//                           fontWeight: FontWeight.bold,
//                           fontSize: 14,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

class PoliceEmergency extends StatelessWidget {
  Future<void> _callNumber(String number) async {
    if (!kIsWeb) {
      await FlutterPhoneDirectCaller.callNumber(number);
    } else {
      final Uri telUri = Uri(scheme: 'tel', path: number);
      if (!await launchUrl(telUri)) {
        if (kDebugMode) {
          print("Could not launch dialer for $number");
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10.0, bottom: 5),
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: InkWell(
          onTap: () => _callNumber('15'),
          child: Container(
            height: 180,
            width: MediaQuery.of(context).size.width * 0.7,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFFD8080),
                  Color(0xFFFB8580),
                  Color(0xFFFBD079),
                ],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.white.withOpacity(0.5),
                    child: Image.asset('assets/police-badge.png'),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Police',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: MediaQuery.of(context).size.width * 0.06,
                    ),
                  ),
                  Text(
                    'In case of police emergency call',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: MediaQuery.of(context).size.width * 0.045,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: 30,
                    width: 80,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        '1-5',
                        style: TextStyle(
                          color: Colors.red[300],
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
