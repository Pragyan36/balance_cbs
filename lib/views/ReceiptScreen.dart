import 'package:collector_app/common/bloc/data_state.dart';
import 'package:collector_app/feature/auth/cubit/pull_data_cubit.dart';
import 'package:collector_app/feature/auth/models/customer_account_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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

        return Container(
          height: 300,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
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
                  headingRowColor: WidgetStateProperty.all(Colors.grey[200]),
                  border: TableBorder.all(color: Colors.grey[300]!, width: 1),
                  columns: const [
                    DataColumn(label: Text('AC TYPES')),
                    DataColumn(label: Text('ACCOUNT')),
                    DataColumn(label: Text('AMOUNT')),
                    DataColumn(label: Text('REMARKS')),
                  ],
                  rows: customers
                      .map((customer) => DataRow(
                            color: WidgetStateProperty.resolveWith((states) {
                              return customers.indexOf(customer).isEven
                                  ? const Color(0xFFD5EBEB)
                                  : const Color(0xFFFAFCFF);
                            }),
                            cells: [
                              DataCell(Text(customer.acName)),
                              DataCell(Text(customer.acNo)),
                              DataCell(
                                  Text(customer.balance.toStringAsFixed(2))),
                              DataCell(Text(customer.remarks)),
                            ],
                          ))
                      .toList(),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Customer List'),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                labelText: 'Search',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(child: _buildTable()),
        ],
      ),
    );
  }
}
