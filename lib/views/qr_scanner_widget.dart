import 'package:flutter/material.dart';

class QRScannerScreen extends StatelessWidget {
  const QRScannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    // Define sizes for QR viewport
    const qrSize = 200.0;
    final verticalMaxSize = (MediaQuery.of(context).size.height - qrSize) / 2;
    final horizontalMaxSize = (MediaQuery.of(context).size.width - qrSize) / 2;

    return Scaffold(
      body: Stack(
        children: [
          // Camera Preview Placeholder
          Container(
            color: Colors.black,
            width: double.infinity,
            height: double.infinity,
          ),

          // QR Scanner Overlay
          Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            color: theme.primaryColor.withOpacity(0.56),
            child: Center(
              child: Container(
                width: qrSize,
                height: qrSize,
                decoration: BoxDecoration(
                  border: Border.all(color: theme.primaryColor, width: 6),
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ),

          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SizedBox(
              height: verticalMaxSize,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Row(
                      children: [
                        Container(
                          height: 60,
                          width: 60,
                          color: Colors.white, // Placeholder for logo
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  Text(
                    "Scan",
                    style: textTheme.displayMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 25),
                  Text(
                    "Please align the QR within frame.",
                    style: textTheme.titleLarge?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),

          // Right Side Controls
          Positioned(
            right: 20,
            top: verticalMaxSize,
            bottom: verticalMaxSize,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.flash_off_rounded),
                  color: Colors.white,
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.image),
                  color: Colors.white,
                  onPressed: () {},
                ),
              ],
            ),
          ),

          // Bottom Section
          Positioned(
            right: 0,
            left: 0,
            bottom: 60,
            child: Column(
              children: [
                // QR Logo Row
                SizedBox(
                  height: 40,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 0, // Example count
                    itemBuilder: (context, index) => Container(
                      width: 40,
                      height: 40,
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      color: Colors.white, // Placeholder for QR logos
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                // Show QR Button
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 20),
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.qr_code),
                    label: const Text("Show my QR Code"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: theme.primaryColor,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Close Button
          Positioned(
            top: MediaQuery.of(context).viewPadding.top + 10,
            left: 20,
            child: IconButton(
              icon: const Icon(Icons.close),
              color: Colors.white,
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
        ],
      ),
    );
  }
}
