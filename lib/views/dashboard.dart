import 'package:collector_app/feature/auth/cubit/pull_data_cubit.dart';
import 'package:collector_app/views/Payment_Report_Screen.dart';
import 'package:collector_app/views/PushDataScreen.dart';
import 'package:collector_app/views/ReceiptScreen.dart';
import 'package:collector_app/views/payment_Screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DashboardWidget extends StatefulWidget {
  const DashboardWidget({super.key});

  @override
  State<DashboardWidget> createState() => _DashboardWidgetState();
}

class _DashboardWidgetState extends State<DashboardWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE6F1FF),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(100),
        child: AppBar(
          backgroundColor: const Color(0xFFFFFFFF),
          automaticallyImplyLeading: false,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(10),
              bottomRight: Radius.circular(10),
            ),
          ),
          flexibleSpace: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Center(
              child: Image.asset(
                'assets/icons/group.png',
                width: 100,
                height: 50,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // First row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                buildIconButton('assets/icons/icon4.svg', 'Receipt', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const ReceiptScreen()),
                  );
                }),
                buildIconButton('assets/icons/icon5.svg', 'Payment', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const PaymentScreen()),
                  );
                }),
              ],
            ),
            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                buildIconButton('assets/icons/icon2.svg', 'Receipt Report', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const PaymentReportScreen()),
                  );
                }),
                buildIconButton('assets/icons/icon1.svg', 'Payment Report', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const PaymentReportScreen()),
                  );
                }),
              ],
            ),
            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                buildIconButton('assets/icons/icon6.svg', 'Push Data', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const PushDataScreen()),
                  );
                }),
                buildIconButton('assets/icons/icon3.svg', 'Pull Data', () {
                  context.read<PullDataCubit>().pullData();

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const ReceiptScreen()),
                  );
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(
                  //     builder: (context) => const PullDataScreen(),
                  //   ),
                  // );
                }),
              ],
            ),
            const Spacer(),
            const SizedBox(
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
      ),
    );
  }

  Widget buildIconButton(String svgPath, String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  blurRadius: 5,
                  offset: const Offset(2, 2),
                ),
              ],
            ),
            child: Center(
              child: SvgPicture.asset(
                svgPath,
                width: 50,
                height: 50,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            text,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
