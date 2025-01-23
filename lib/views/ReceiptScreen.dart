import 'package:collector_app/common/bloc/data_state.dart';
import 'package:collector_app/feature/auth/cubit/pull_data_cubit.dart';
import 'package:collector_app/feature/auth/models/customer_account_model.dart';
import 'package:collector_app/views/qr_scanner_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
  List<CustomerAccountModel> customers = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Align(
          alignment: Alignment.bottomCenter,
          child: Center(
            child: Image.asset(
              'assets/icons/group.png',
              height: 120,
              width: 100,
            ),
          ),
        ),
        backgroundColor: Colors.white,
      ),
      body: Container(
        color: const Color(0xFFE6F1FF),
        child: Column(
          children: [
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20.0, vertical: 15.0),
              child: SizedBox(
                height: 48, // Adjust height for better alignment
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          prefixIcon: Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 15.0),
                            child: SvgPicture.asset(
                              'assets/icons/filter.svg',
                              height: 30,
                              width: 30,
                              fit: BoxFit.scaleDown,
                            ),
                          ),
                          labelText: 'Search',
                          border: const OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const QRScannerScreen(),
                          ),
                        );
                      },
                      child: SvgPicture.asset(
                        'assets/icons/qr_scan.svg',
                        height: 40,
                        width: 40,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(child: _buildTable()),
          ],
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
  }

  Widget _buildTable() {
    return BlocConsumer<PullDataCubit, CommonState>(
      listener: (context, state) {
        if (state is CommonError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message ?? 'Error fetching data')),
          );
        }
      },
      builder: (context, state) {
        if (state is CommonLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is CommonDataFetchSuccess<CustomerAccountModel>) {
          customers = state.data;
        }

        return ListView.builder(
          controller: _verticalController,
          itemCount: (customers.length / 4).ceil(),
          itemBuilder: (context, index) {
            final start = index * 4;
            final end =
                (start + 4 < customers.length) ? start + 4 : customers.length;

            return Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Name: Ram",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const Text(
                    "Address: Bhaktapur",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const Text(
                    "Group Name: ****** ",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 10),
                  SingleChildScrollView(
                    controller: _horizontalController,
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      headingRowColor:
                          MaterialStateProperty.all(Colors.grey[200]),
                      border:
                          TableBorder.all(color: Colors.grey[300]!, width: 1),
                      columns: const [
                        DataColumn(label: Text('AC TYPES')),
                        DataColumn(label: Text('ACCOUNT')),
                        DataColumn(label: Text('AMOUNT')),
                        DataColumn(label: Text('REMARKS')),
                      ],
                      rows: customers
                          .sublist(start, end)
                          .map((customer) => DataRow(
                                color:
                                    MaterialStateProperty.resolveWith((states) {
                                  return customers.indexOf(customer).isEven
                                      ? const Color(0xFFD5EBEB)
                                      : const Color(0xFFFAFCFF);
                                }),
                                cells: [
                                  DataCell(Text(customer.acName)),
                                  DataCell(Text(customer.acNo)),
                                  DataCell(
                                    Center(
                                      child: Text(
                                        customer.balance.toStringAsFixed(2),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ),
                                  DataCell(Text(customer.remarks ?? "")),
                                ],
                              ))
                          .toList(),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
