import 'package:flutter/material.dart';
// ignore: unused_import
import 'package:first_app/utils/constants.dart';

// ignore: must_be_immutable
// class PrimaryButton extends StatelessWidget {
//   final String title;
//   final Function onPressed;
//   bool loading;
//   PrimaryButton(
//       {super.key, required this.title, required this.onPressed, this.loading = false});

//         get kColorRed => null;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 50,
//       width: double.infinity,
//       child: ElevatedButton(
//         onPressed: () {
//           onPressed();
//         },
//         style: ElevatedButton.styleFrom(
//             backgroundColor: kColorRed,
//             shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(30))),
//         child: Text(
//           title,
//           style: TextStyle(fontSize: 18),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  final String title;
  final Function? onPressed; // Keeping as Function

  const PrimaryButton({super.key, required this.title, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed as VoidCallback?, // Cast to VoidCallback?
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }
}
