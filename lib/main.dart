//
// import 'dart:math';
//
// import 'package:cyper_works/product_page.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'login_screen.dart';
// import 'minfo_page.dart';
//
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//
//     return ScreenUtilInit(
//       designSize: const Size(375, 640),
//       minTextAdapt: true,
//       splitScreenMode: true,
//       // Use builder only if you need to use library outside ScreenUtilInit context
//       builder: (_ , child) {
//         return MaterialApp(
//           debugShowCheckedModeBanner: false,
//           title: 'Open Fashion',
//           theme: ThemeData(
//             primarySwatch: Colors.blue,
//             textTheme: Typography.englishLike2018.apply(fontSizeFactor: 1.sp),
//           ),
//           home: child,
//         );
//       },
//        child: ProductPage(),
//      // child: LoginScreen(),
//     );
//   }
//
//
//
//
//
// }
//
// // class QuotesHome extends StatefulWidget {
// //   const QuotesHome({super.key});
// //
// //   @override
// //   State<QuotesHome> createState() => _QuotesHomeState();
// // }
// //
// // class _QuotesHomeState extends State<QuotesHome> {
// //   final List<String> quotes = [
// //     "Believe you can and you're halfway there.",
// //     "Small progress is still progress.",
// //     "Dream big. Start small. Act now.",
// //     "Success is not final, failure is not fatal.",
// //     "Do something today your future self will thank you for."
// //   ];
// //
// //   String currentQuote = "Tap the button to see a quote!";
// //
// //   void showRandomQuote() {
// //     final random = Random();
// //     setState(() {
// //       currentQuote = quotes[random.nextInt(quotes.length)];
// //     });
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text("Favorite Quotes"),
// //         centerTitle: true,
// //       ),
// //       body: Center(
// //         child: Padding(
// //           padding: const EdgeInsets.all(20.0),
// //           child: Column(
// //             mainAxisAlignment: MainAxisAlignment.spaceAround,
// //             children: [
// //               Text(
// //                 currentQuote,
// //                 textAlign: TextAlign.center,
// //                 style: const TextStyle(
// //                   fontSize: 22,
// //                   fontStyle: FontStyle.italic,
// //                 ),
// //               ),
// //               const SizedBox(height: 30),
// //               ElevatedButton(
// //                 onPressed: showRandomQuote,
// //                 child: const Text("Show Random Quote"),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
//
// class HomePage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Shopping web")),
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.all(10.0),
//           child: ElevatedButton(
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => MinfoPage()),
//               );
//             },
//             child: const Text("Click Here"),
//           ),
//         ),
//       ),
//       backgroundColor: Color.fromARGB(0, 54, 54, 200),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'screens/main_navigation.dart';
import 'providers/app_provider.dart';
import 'screens/main_navigation.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppProvider(),
      child: MaterialApp(
        title: 'Sneaker Store',
        theme: AppTheme.theme,
        debugShowCheckedModeBanner: false,
        home: const MainNavigation(),
      ),
    );
  }
}
