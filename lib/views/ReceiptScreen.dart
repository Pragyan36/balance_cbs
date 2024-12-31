import 'package:collector_app/views/qr_scanner_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ReceiptScreen extends StatefulWidget {
  const ReceiptScreen({super.key});

  @override
  State<ReceiptScreen> createState() => _ReceiptScreenState();
}

class _ReceiptScreenState extends State<ReceiptScreen> {
  final TextEditingController _searchController = TextEditingController();

  List<String> filteredSuggestions = [];

  @override
  void initState() {
    super.initState();
    // Initialize with all suggestions
  }

  void _filterSuggestions(String query) {
    setState(() {});
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: AppBar(
          elevation: 2,
          backgroundColor: const Color(0xFFFFFFFF),
          automaticallyImplyLeading: false,
          titleSpacing: 0,
          title: Stack(
            children: [
              Container(
                width: MediaQuery.of(context).size.width,
                padding: const EdgeInsets.symmetric(horizontal: 0),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned(
                      left: 9,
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
                        height: 70,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          toolbarHeight: 130,
        ),
      ),
      backgroundColor: const Color(0xFFE6F1FF),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 30, left: 10, right: 10),
            child: SizedBox(
              height: 40,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        prefixIcon: Padding(
                          padding: const EdgeInsets.only(left: 10, right: 10),
                          child: SvgPicture.asset(
                            'assets/icons/filter.svg',
                            height: 20,
                            width: 20,
                          ),
                        ),
                        suffixIcon: const Padding(
                          padding: EdgeInsets.only(left: 10, right: 10),
                          child: Icon(
                            Icons.search,
                            color: Colors.black,
                          ),
                        ),
                        hintText: 'Hinted search text',
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 2.0, horizontal: 3.0),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30.0),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 48,
                    child: Tooltip(
                      message: 'Scan QR Code',
                      child: IconButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const QRScannerScreen(),
                            ),
                          );
                        },
                        icon: SvgPicture.asset(
                          'assets/icons/qr_scan.svg',
                          height: 58,
                          width: 58,
                          fit: BoxFit.contain,
                        ),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredSuggestions.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(filteredSuggestions[index]),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content:
                            Text('Selected: ${filteredSuggestions[index]}'),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          const SizedBox(
            height: 30,
            width: double.infinity,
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
