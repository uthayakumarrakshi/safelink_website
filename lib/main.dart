// import 'package:first_app/child/bottom_page.dart';
// import 'package:first_app/child/bottom_screens/child_home_page.dart';
// import 'package:first_app/db/share_pref.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:first_app/utils/flutter_background_services.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:flutter/foundation.dart'; // Required for kIsWeb

// final navigatorkey = GlobalKey<ScaffoldMessengerState>();

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   // Initialize Firebase with your provided configuration
//   await Firebase.initializeApp(
//     options: const FirebaseOptions(
//       apiKey: "AIzaSyDXO6H3PlBEWproOUmiOwnPAe078_gA_KY",
//       authDomain: "safe-link-7c46e.firebaseapp.com",
//       databaseURL: "https://safe-link-7c46e-default-rtdb.asia-southeast1.firebasedatabase.app",
//       projectId: "safe-link-7c46e",
//       storageBucket: "safe-link-7c46e.firebasestorage.app",
//       messagingSenderId: "1043762361562",
//       appId: "1:1043762361562:web:73eb9b18fac66fa03fa1e3",
//       measurementId: "G-NZWZLH3V2K",
//     ),
//   );

//   await MySharedPrefference.init();
  
//   // Note: Background services often don't work on Web. 
//   // We check if it's NOT web before initializing background services.
//   if (!kIsWeb) {
//     await initializeService();
//   }

//   runApp(const MyApp());
// }

// Future<void> initializeService() async {
//   // Your background service logic here
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Safe Link',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         textTheme: GoogleFonts.firaSansTextTheme(
//           Theme.of(context).textTheme,
//         ),
//         primarySwatch: Colors.blue,
//       ),
//       home: BottomPage(),
//     );
//   }
// }



import 'package:first_app/child/bottom_page.dart';
import 'package:first_app/child/bottom_screens/child_home_page.dart';
import 'package:first_app/db/share_pref.dart';
import 'package:first_app/hive_service.dart'; // Add Hive service import
import 'package:firebase_core/firebase_core.dart';
import 'package:first_app/services/hive_service.dart';
import 'package:first_app/utils/flutter_background_services.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/foundation.dart'; // Required for kIsWeb

final navigatorkey = GlobalKey<ScaffoldMessengerState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // Initialize Firebase with your provided configuration
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyDXO6H3PlBEWproOUmiOwnPAe078_gA_KY",
        authDomain: "safe-link-7c46e.firebaseapp.com",
        databaseURL: "https://safe-link-7c46e-default-rtdb.asia-southeast1.firebasedatabase.app",
        projectId: "safe-link-7c46e",
        storageBucket: "safe-link-7c46e.firebasestorage.app",
        messagingSenderId: "1043762361562",
        appId: "1:1043762361562:web:73eb9b18fac66fa03fa1e3",
        measurementId: "G-NZWZLH3V2K",
      ),
    );
    print("Firebase initialized successfully");
  } catch (e) {
    print("Error initializing Firebase: $e");
  }

  try {
    // Initialize SharedPreferences
    await MySharedPrefference.init();
    print("SharedPreferences initialized successfully");
  } catch (e) {
    print("Error initializing SharedPreferences: $e");
  }

  try {
    // Initialize Hive for local database (works on both web and mobile)
    await HiveService.init();
    print("Hive initialized successfully");
  } catch (e) {
    print("Error initializing Hive: $e");
  }
  
  // Note: Background services often don't work on Web. 
  // We check if it's NOT web before initializing background services.
  if (!kIsWeb) {
    try {
      await initializeService();
      print("Background service initialized successfully");
    } catch (e) {
      print("Error initializing background service: $e");
    }
  } else {
    print("Running on web - skipping background service initialization");
  }

  runApp(const MyApp());
}

Future<void> initializeService() async {
  // Your background service logic here
  // For example:
  // await FlutterBackgroundService().initialize();
  // await FlutterBackgroundService().startService();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Safe Link',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.firaSansTextTheme(
          Theme.of(context).textTheme,
        ),
        primarySwatch: Colors.blue,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: BottomPage(),
      scaffoldMessengerKey: navigatorkey, // Use the global key
    );
  }
}