// import 'package:fluter_money_share_app/views/input_money_share_ui.dart';
import 'package:flutter/material.dart';

class SplashScreenShareUi extends StatefulWidget {
  const SplashScreenShareUi({super.key});

  @override
  State<SplashScreenShareUi> createState() => _SplashScreenShareUiState();
}

class _SplashScreenShareUiState extends State<SplashScreenShareUi> {
  @override
  void initState() {
    // โค้ดดีเลย์หน้าจอ หน่วง 3 วินาที
    // Future.delayed(Duration(seconds: 3), () {
    //   Navigator.pushReplacement(
    //     context,
    //     MaterialPageRoute(
    //       builder: (context) => InputMoneyShareUi(),
    //     ),
    //   );
    // });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/logo.png',
              width: 200,
              height: 200,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 30),
            Text(
              'แชร์เงินกันเถอะ',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(
              height: 30,
            ),
            CircularProgressIndicator(
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
