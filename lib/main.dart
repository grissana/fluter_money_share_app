import 'package:fluter_money_share_app/views/input_money_share_ui.dart';
// import 'package:fluter_money_share_app/views/splash_screen_share_ui.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    SplashScreenUi(),
  );
}

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // ปิดแบนเนอร์ Debug
      home: InputMoneyShareUi(), //เรียกหน้า Home

      // theme: ThemeData(
      //   textTheme: GoogleFonts.outfitTextTheme(
      //     Theme.of(context).textTheme,
      //   ),
      // ),
    );
  }
}
