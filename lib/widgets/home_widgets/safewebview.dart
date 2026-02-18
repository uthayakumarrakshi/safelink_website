//import 'package:flutter/cupertino.dart';
// import 'dart:ui' as ui;
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';

// class SafeWebView extends StatelessWidget {
//   final String? url;
//    SafeWebView({this.url});
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: WebView(
//         initialUrl: url,
//       ), 
//     );
//   }
// }

// safe_webview.dart

// ignore: unused_import
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';

// // Conditional import: only use web version if on Flutter Web
// import 'webview_stub.dart'
//   if (dart.library.html) 'webview_web.dart';

// class SafeWebView extends StatelessWidget {
//   final String url;
//   const SafeWebView({required this.url});

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: buildWebView(url),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class SafeWebView extends StatelessWidget {
  final String? url;
  const SafeWebView({this.url, super.key});

  @override
  Widget build(BuildContext context) {
    final controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(url ?? "https://flutter.dev"));

    return SafeArea(
      child: WebViewWidget(controller: controller),
    );
  }
}
