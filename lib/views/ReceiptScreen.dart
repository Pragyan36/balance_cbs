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
  final ScrollController _horizontalController = ScrollController();
  final ScrollController _verticalController = ScrollController();

  List<String> filteredSuggestions = [];

  final List<List<String>> tableData = [
    ['AC TYPES', 'ACCOUNT', 'AMOUNT', 'REMARKS'],
    ['General SAVING', '01GS0000000001', '10,000.00', '*****'],
    ['REGULAR SAVING', '****', '***', '*****'],
    ['BUSINESS LOAN', '*****', '*****', '*****'],
    ['OTHER INCOMES', '*****', '*****', '*****'],
    ['TOTAL', '*****', '*****', '*****'],
    ['ADDITIONAL FUND', '', '', ''],
  ];

  Widget _buildTable() {
    return Container(
      height: 300,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(1),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      margin: const EdgeInsets.all(10),
      child: Scrollbar(
        controller: _verticalController,
        thumbVisibility: true,
        child: SingleChildScrollView(
          controller: _verticalController,
          child: SingleChildScrollView(
            controller: _horizontalController,
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowColor: MaterialStateProperty.all(Colors.grey[200]),
              border: TableBorder.all(
                color: Colors.grey[300]!,
                width: 1,
              ),
              columns: List.generate(
                4,
                (index) => DataColumn(
                  label: Text(
                    tableData[0][index],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              rows: List.generate(
                6,
                (rowIndex) => DataRow(
                  color: MaterialStateProperty.all(
                    rowIndex.isEven
                        ? const Color(0xFFD5EBEB)
                        : const Color(0xFFFAFCFF),
                  ),
                  cells: List.generate(
                    4,
                    (colIndex) => DataCell(
                      Text(
                        tableData[rowIndex + 1][colIndex],
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    _horizontalController.dispose();
    _verticalController.dispose();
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
                          icon:
                              const Icon(Icons.arrow_back, color: Colors.black),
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
        body: SingleChildScrollView(
          child: Column(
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
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: GestureDetector(
                                onTap: () {},
                                child: SvgPicture.asset(
                                  'assets/icons/filter.svg',
                                  height: 15,
                                  width: 15,
                                ),
                              ),
                            ),
                            suffixIcon: const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Icon(
                                Icons.search,
                                color: Colors.black,
                              ),
                            ),
                            hintText: 'Hinted search text',
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 2.0,
                              horizontal: 3.0,
                            ),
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
                              fit: BoxFit.cover,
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
              const Padding(
                padding: EdgeInsets.only(right: 40, left: 10, top: 6),
                child: Row(
                  children: [
                    Text(
                      "Name ",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        ":Ram Bahadur Shrestha",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(right: 30, left: 10, top: 1),
                child: Row(
                  children: [
                    Text(
                      "Address ",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        ":Kathmandu",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(right: 30, left: 10, top: 0.1),
                child: Row(
                  children: [
                    Text(
                      "Group Name ",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        ":Center",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              _buildTable(), // First Table
              const Row(
                children: [
                  Padding(
                    padding: EdgeInsets.only(right: 15, left: 10, top: 3),
                    child: Text(
                      "Name ",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      ":Ram Bahadur Shrestha",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),

              const Padding(
                padding: EdgeInsets.only(right: 40, left: 10, top: 3),
                child: Row(
                  children: [
                    Text(
                      "Address ",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        ":Kathmandu",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(right: 40, left: 10, top: 3),
                child: Row(
                  children: [
                    Text(
                      "Group Name ",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        ":Center",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              _buildTable(), // Second Table
              ListView.builder(
                shrinkWrap: true,
                itemCount: filteredSuggestions.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 1.0),
                      child: Text(
                        filteredSuggestions[index],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          height: 1.2,
                        ),
                      ),
                    ),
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
            ],
          ),
        ));
  }
}
