// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';


// class Customer {
//   final String accountType;
//   final String accountNumber;
//   final double amount;
//   final String remarks;

//   Customer({
//     required this.accountType,
//     required this.accountNumber,
//     required this.amount,
//     required this.remarks,
//   });
// }


// abstract class CommonState {}

// class CommonStateInitial extends CommonState {}

// class CommonStateLoading extends CommonState {}

// class CommonStateSuccess<T> extends CommonState {
//   final T data;

//   CommonStateSuccess({required this.data});
// }

// class CommonStateError extends CommonState {
//   final String? message;

//   CommonStateError({this.message});
// }


// class CustomerCubit extends Cubit<CommonState> {
//   CustomerCubit() : super(CommonStateInitial());

//   Future<void> fetchCustomers() async {
//     emit(CommonStateLoading());
//     try {
//       // Simulated customer data
//       final List<Customer> customerList = [
//         Customer(
//             accountType: 'General SAVING',
//             accountNumber: '01GS0000000001',
//             amount: 10000.00,
//             remarks: '*****'),
//         Customer(
//             accountType: 'REGULAR SAVING',
//             accountNumber: '****',
//             amount: 0,
//             remarks: '*****'),
//         Customer(
//             accountType: 'BUSINESS LOAN',
//             accountNumber: '*****',
//             amount: 0,
//             remarks: '*****'),
//         Customer(
//             accountType: 'OTHER INCOMES',
//             accountNumber: '*****',
//             amount: 0,
//             remarks: '*****'),
//         Customer(
//             accountType: 'TOTAL',
//             accountNumber: '*****',
//             amount: 0,
//             remarks: '*****'),
//         Customer(
//             accountType: 'ADDITIONAL FUND',
//             accountNumber: '',
//             amount: 0,
//             remarks: ''),
//       ];

//       emit(CommonStateSuccess<List<Customer>>(data: customerList));
//     } catch (error) {
//       emit(CommonStateError(message: error.toString()));
//     }
//   }
// }


// class ReceiptScreen extends StatefulWidget {
//   const ReceiptScreen({super.key});

//   @override
//   State<ReceiptScreen> createState() => _ReceiptScreenState();
// }

// class _ReceiptScreenState extends State<ReceiptScreen> {
//   final TextEditingController _searchController = TextEditingController();
//   final ScrollController _horizontalController = ScrollController();
//   final ScrollController _verticalController = ScrollController();
//   List<Customer> customers = [];

//   @override
//   void initState() {
//     super.initState();
//     // Make sure the context has access to CustomerCubit
//     context.read<CustomerCubit>().fetchCustomers();
//   }

//   Widget _buildTable() {
//     return BlocConsumer<CustomerCubit, CommonState>(
//       listener: (context, state) {
//         if (state is CommonStateError) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text(state.message ?? 'Error fetching data')),
//           );
//         }
//       },
//       builder: (context, state) {
//         if (state is CommonStateLoading) {
//           return const Center(child: CircularProgressIndicator());
//         }

//         if (state is CommonStateSuccess<List<Customer>>) {
//           customers = state.data;
//         }

//         return Container(
//           height: 300,
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(10),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.blue.withOpacity(0.2),
//                 spreadRadius: 1,
//                 blurRadius: 2,
//                 offset: const Offset(0, 1),
//               ),
//             ],
//           ),
//           margin: const EdgeInsets.all(10),
//           child: Scrollbar(
//             controller: _verticalController,
//             thumbVisibility: true,
//             child: SingleChildScrollView(
//               controller: _verticalController,
//               child: SingleChildScrollView(
//                 controller: _horizontalController,
//                 scrollDirection: Axis.horizontal,
//                 child: DataTable(
//                   headingRowColor: MaterialStateProperty.all(Colors.grey[200]),
//                   border: TableBorder.all(color: Colors.grey[300]!, width: 1),
//                   columns: const [
//                     DataColumn(label: Text('AC TYPES')),
//                     DataColumn(label: Text('ACCOUNT')),
//                     DataColumn(label: Text('AMOUNT')),
//                     DataColumn(label: Text('REMARKS')),
//                   ],
//                   rows: customers
//                       .map((customer) => DataRow(
//                             color: MaterialStateProperty.resolveWith((states) {
//                               return customers.indexOf(customer).isEven
//                                   ? const Color(0xFFD5EBEB)
//                                   : const Color(0xFFFAFCFF);
//                             }),
//                             cells: [
//                               DataCell(Text(customer.accountType)),
//                               DataCell(Text(customer.accountNumber)),
//                               DataCell(
//                                   Text(customer.amount.toStringAsFixed(2))),
//                               DataCell(Text(customer.remarks)),
//                             ],
//                           ))
//                       .toList(),
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Customer List'),
//         backgroundColor: Colors.blue,
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: TextField(
//               controller: _searchController,
//               decoration: const InputDecoration(
//                 labelText: 'Search',
//                 border: OutlineInputBorder(),
//               ),
//             ),
//           ),
//           Expanded(child: _buildTable()),
//         ],
//       ),
//     );
//   }
// }

// void main() {
//   runApp(
//     BlocProvider(
//       create: (context) => CustomerCubit(),
//       child: const MaterialApp(
//         home: ReceiptScreen(),
//       ),
//     ),
//   );
// }
