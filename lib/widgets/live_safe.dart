import 'package:first_app/child/bottom_screens/contacts_page.dart';
import 'package:first_app/components/PrimaryButton.dart';
import 'package:first_app/db/db_services.dart';
import 'package:first_app/model/contactsm.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sqflite/sqflite.dart';
import 'package:url_launcher/url_launcher.dart'; // ✅ For launching URLs
import 'package:flutter/material.dart';

import 'home_widgets/live_safe/BusStationCard.dart';
import 'home_widgets/live_safe/HospitalCard.dart';
import 'home_widgets/live_safe/PharmacyCard.dart';
import 'home_widgets/live_safe/PoliceStationCard.dart';

// class MapUtils {
//   static Future<void> openMap(String location) async {
//     String googleUrl = 'https://www.google.com/maps/search/$location';
//     final Uri uri = Uri.parse(googleUrl);

//     try {
//       if (await canLaunchUrl(uri)) {
//         await launchUrl(uri, mode: LaunchMode.externalApplication);
//       } else {
//         throw 'Could not launch $googleUrl';
//       }
//     } catch (e) {
//       Fluttertoast.showToast(
//         msg: 'Something went wrong! Please call the emergency number.',
//         toastLength: Toast.LENGTH_LONG,
//         gravity: ToastGravity.BOTTOM,
//       );
//     }
//   }
// }

// class LiveSafe extends StatelessWidget {
//   const LiveSafe({super.key});

//   // ✅ Pass the function from MapUtils
//   void openMap(String location) {
//     MapUtils.openMap(location);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 90,
//       width: MediaQuery.of(context).size.width,
//       child: ListView(
//         physics: BouncingScrollPhysics(),
//         scrollDirection: Axis.horizontal,
//         children: [
//           PoliceStationCard(),
//           HospitalCard(),
//           PharmacyCard(),
//           BusStationCard(),
//         ],
//       ),
//     );
//   }
// }
class LiveSafe extends StatelessWidget {
  const LiveSafe({Key? key}) : super(key: key);

  static Future<void> openMap(String location) async {
    String googleUrl = 'https://www.google.com/maps/search/$location';
    final Uri uri = Uri.parse(googleUrl);

    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        Fluttertoast.showToast(
          msg: 'Could not open maps. Please search manually on Google Maps.',
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM,
        );
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'Something went wrong! Please try again.',
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      width: MediaQuery.of(context).size.width,
      child: ListView(
        physics: BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        children: [
          PoliceStationCard(onMapFunction: openMap),
          HospitalCard(onMapFunction: openMap),
          PharmacyCard(onMapFunction: openMap),
          BusStationCard(onMapFunction: openMap),
        ],
      ),
    );
  }
}
