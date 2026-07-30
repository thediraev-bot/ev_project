// import 'package:flutter/material.dart';
// import 'ev_landing_page.dart';

// void main() {
//   runApp(const EvApp());
// }

// class EvApp extends StatelessWidget {
//   const EvApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'EV Landing Page',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         fontFamily: 'Roboto',
//         useMaterial3: true,
//       ),
//       home: const EvLandingPage(),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'ev_landing_page.dart';

void main() {
  runApp(const EvApp());
}

class EvApp extends StatelessWidget {
  const EvApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EV Landing Page',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      home: const EvLandingPage(),
    );
  }
}