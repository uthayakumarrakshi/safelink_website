// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// import 'package:first_app/child/bottom_screens/add_contacts.dart';
// import 'package:first_app/child/bottom_screens/chat_page.dart';
// import 'package:first_app/child/bottom_screens/child_home_page.dart';
// import 'package:first_app/child/bottom_screens/profile_page.dart';
// import 'package:first_app/child/bottom_screens/review_page.dart';
// import 'package:first_app/profile_mode/settings.dart';

// class BottomPage extends StatefulWidget {
//   const BottomPage({Key? key}) : super(key: key);

//   @override
//   State<BottomPage> createState() => _BottomPageState();
// }

// class _BottomPageState extends State<BottomPage> {
//   int currentIndex = 0;

//   final List<Widget> pages = const [
//     HomeScreen(),
//     AddContactsPage(),
//     CheckUserStatusBeforeChat(),
//     ReviewPage(),
//     SettingsPage(),
//   ];

//   void onTapped(int index) {
//     setState(() {
//       currentIndex = index;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         SystemNavigator.pop(); // Close the app on back button
//         return true;
//       },
//       child: Scaffold(
//         body: pages[currentIndex],
//         bottomNavigationBar: BottomNavigationBar(
//           currentIndex: currentIndex,
//           onTap: onTapped,
//           selectedItemColor: Colors.pink,
//           unselectedItemColor: Colors.grey,
//           type: BottomNavigationBarType.fixed,
//           items: const [
//             BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
//             BottomNavigationBarItem(icon: Icon(Icons.contacts), label: "Contacts"),
//             BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chat"),
//             BottomNavigationBarItem(icon: Icon(Icons.rate_review), label: "Review"),
//             BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
//           ],
//         ),
//       ),
//     );
//   }
// }
// import 'package:first_app/widgets/fab_bottom_app_bar.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// import 'package:first_app/child/bottom_screens/add_contacts.dart';
// import 'package:first_app/child/bottom_screens/chat_page.dart';
// import 'package:first_app/child/bottom_screens/child_home_page.dart';
// import 'package:first_app/child/bottom_page.dart';
// import 'package:first_app/child/bottom_screens/profile_page.dart';
// import 'package:first_app/child/bottom_screens/review_page.dart';
// import 'package:first_app/profile_mode/settings.dart';

// class BottomPage extends StatefulWidget {
//   BottomPage({Key? key}) : super(key: key);

//   @override
//   State<BottomPage> createState() => _BottomPageState();
// }

// class _BottomPageState extends State<BottomPage> {
//   int currentIndex = 0;
//   List<Widget> pages = [
//     HomeScreen(),
//     AddContactsPage(),
//     CheckUserStatusBeforeChat(),
//     ReviewPage(),
//     // CheckUserStatusBeforeChatOnProfile(),
//     SettingsPage()
//     // ReviewPage(),
//   ];
//   onTapped(int index) {
//     setState(() {
//       currentIndex = index;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//         onWillPop: () async {
//           SystemNavigator.pop();
//           return true;
//         },
//         child: DefaultTabController(
//           initialIndex: currentIndex,
//           length: pages.length,
//           child: Scaffold(
//               body: pages[currentIndex],
//               bottomNavigationBar: FABBottomAppBar(
//                 onTabSelected: onTapped,
//                 items: [
//                   FABBottomAppBarItem(iconData: Icons.home, text: "home"),
//                   FABBottomAppBarItem(
//                       iconData: Icons.contacts, text: "contacts"),
//                   FABBottomAppBarItem(iconData: Icons.chat, text: "chat"),
//                   FABBottomAppBarItem(
//                       iconData: Icons.rate_review, text: "Ratings"),
//                   FABBottomAppBarItem(
//                       iconData: Icons.settings, text: "Settings"),
//                 ],
//               )),
//         ));
//   }
// }




import 'package:first_app/profile_mode/settings.dart';
import 'package:first_app/widgets/fab_bottom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Import your screens
import 'package:first_app/child/bottom_screens/add_contacts.dart';
import 'package:first_app/child/bottom_screens/chat_page.dart';
import 'package:first_app/child/bottom_screens/child_home_page.dart';
import 'package:first_app/child/bottom_screens/profile_page.dart';
import 'package:first_app/child/bottom_screens/review_page.dart';

class BottomPage extends StatefulWidget {
  BottomPage({Key? key}) : super(key: key);

  @override
  State<BottomPage> createState() => _BottomPageState();
}

class _BottomPageState extends State<BottomPage> {
  int currentIndex = 0;
  List<Widget> pages = [
    HomeScreen(),
    AddContactsPage(),
    CheckUserStatusBeforeChat(),
    ReviewPage(),
    // CheckUserStatusBeforeChatOnProfile(),
    SettingsPage()
    // ReviewPage(),
  ];
  onTapped(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: () async {
          SystemNavigator.pop();
          return true;
        },
        child: DefaultTabController(
          initialIndex: currentIndex,
          length: pages.length,
          child: Scaffold(
              body: pages[currentIndex],
              bottomNavigationBar: FABBottomAppBar(
                onTabSelected: onTapped,
                items: [
                  FABBottomAppBarItem(iconData: Icons.home, text: "home"),
                  FABBottomAppBarItem(
                      iconData: Icons.contacts, text: "contacts"),
                  FABBottomAppBarItem(iconData: Icons.chat, text: "chat"),
                  FABBottomAppBarItem(
                      iconData: Icons.rate_review, text: "Ratings"),
                  FABBottomAppBarItem(
                      iconData: Icons.settings, text: "Settings"),
                ],
              )),
        ));
  }
}



