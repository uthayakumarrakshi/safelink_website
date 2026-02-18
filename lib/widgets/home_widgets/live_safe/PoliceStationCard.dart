import 'package:flutter/material.dart';
import 'package:first_app/widgets/live_safe.dart';

// class PoliceStationCard extends StatelessWidget {
//   const PoliceStationCard({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 20),
//       child: Column(
//         children: [
//           InkWell(
//             onTap: () {
//               MapUtils.openMap('Police stations near me');
//             },
//             child: Card(
//               elevation: 3,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Container(
//                 height: 50,
//                 width: 50,
//                 child: Center(
//                   child: Image.asset(
//                     'police-badge.png',
//                     height: 32,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           Text('Police Stations')
//         ],
//       ),
//     );
//   }
// }
class PoliceStationCard extends StatelessWidget {
  final Function? onMapFunction;
  const PoliceStationCard({Key? key, this.onMapFunction}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20),
      child: Column(
        children: [
          InkWell(
            onTap: () {
              onMapFunction!('Police stations near me');
            },
            child: Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Container(
                height: 50,
                width: 50,
                child: Center(
                  child: Image.asset(
                    'assets/police-badge.png',
                    height: 32,
                  ),
                ),
              ),
            ),
          ),
          Text('Police Stations')
        ],
      ),
    );
  }
}