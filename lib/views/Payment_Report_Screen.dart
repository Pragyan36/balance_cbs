import 'package:flutter/material.dart';

class PaymentReportScreen extends StatelessWidget {
  const PaymentReportScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFFFFF),
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        title: Stack(
          children: [
            Positioned(
              left: 8,
              top: 0,
              bottom: 0,
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
            Center(
              child: Image.asset(
                'assets/icons/group.png',
                height: 50,
              ),
            ),
          ],
        ),
      ),
      backgroundColor: const Color(0xFFE6F1FF),
      body: const Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          SizedBox(
            height: 30,
            width: 392,
            child: ColoredBox(
              color: Color(0xFF1DB207),
              child: Center(
                child: Text(
                  'Info Brain Solution Pvt. Ltd.',
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
