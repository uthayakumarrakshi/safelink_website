
// import 'package:first_app/utils/quotes.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart'; // ✅ Import this

// // ignore: must_be_immutable
// class CustomAppBar extends StatelessWidget {
//   Function? onTap;
//   int? quoteIndex;

//   CustomAppBar({super.key, this.onTap, this.quoteIndex});

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         onTap!();
//       },
//       child: Container(
//         child: Text(
//           sweetSayings[quoteIndex!],
//           textAlign: TextAlign.center,
//           style: GoogleFonts.roboto( // ✅ Use Roboto from google_fonts
//             fontSize: 14,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:first_app/utils/quotes.dart';
import 'package:flutter/widgets.dart';

class CustomAppBar extends StatelessWidget {
  // const CustomAppBar({super.key});
  Function? onTap;
  int? quoteIndex;
  CustomAppBar({this.onTap, this.quoteIndex});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTap!();
      },
      child: Container(
        child: Text(
          sweetSayings[quoteIndex!],
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}