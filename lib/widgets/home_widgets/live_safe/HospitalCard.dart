import 'package:flutter/material.dart';
import 'package:first_app/widgets/live_safe.dart'; // to get access to MapUtils

// class HospitalCard extends StatelessWidget {
//   const HospitalCard({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 20),
//       child: Column(
//         children: [
//           InkWell(
//             onTap: () {
//               MapUtils.openMap("Hospitals near me");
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
//                     'hospital.png', // ✅ Correct path!
//                     height: 32,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           Text('Hospitals')
//         ],
//       ),
//     );
//   }
// }
class HospitalCard extends StatelessWidget {
  final Function? onMapFunction;

  const HospitalCard({Key? key, this.onMapFunction}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20),
      child: Column(
        children: [
          InkWell(
            onTap: () {
              onMapFunction!('Hospitals near me');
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
                    'assets/hospital.png',
                    height: 32,
                  ),
                ),
              ),
            ),
          ),
          Text('Hospitals')
        ],
      ),
    );
  }
}