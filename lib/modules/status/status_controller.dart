import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StatusController extends GetxController {
  final horizontalController = ScrollController();
  final verticalController = ScrollController();
  final searchId = TextEditingController();

  final columns = <DataColumn>[
    DataColumn(label: Text('Date')),
    DataColumn(label: Text('Status')),
    DataColumn(label: Text('Type')),
    DataColumn(label: Text('Priority')),
    DataColumn(label: Text('Initiated')),
    DataColumn(label: Text('Approval HOD')),
    DataColumn(label: Text('Approval CEO')),
    DataColumn(label: Text('Implemented')),
    DataColumn(label: Text('Reviewed By')),
  ];

  final rows = <DataRow>[
    DataRow(
      cells: [
        DataCell(Text('2023-10-01')),
        DataCell(Text('Pending')),
        DataCell(Text('Bug Fix')),
        DataCell(Text('High')),
        DataCell(Text('Alice')),
        DataCell(Text('Bob')),
        DataCell(Text('Charlie')),
        DataCell(Text('David')),
        DataCell(Text('Eve')),
      ],
    ),
    DataRow(
      cells: [
        DataCell(Text('2023-10-02')),
        DataCell(Text('Approved')),
        DataCell(Text('Feature')),
        DataCell(Text('Medium')),
        DataCell(Text('Frank')),
        DataCell(Text('Grace')),
        DataCell(Text('Heidi')),
        DataCell(Text('Ivan')),
        DataCell(Text('Judy')),
      ],
    ),
  ];

  
  @override
  void onClose() {
    searchId.dispose();
    horizontalController.dispose();
    verticalController.dispose();
    super.onClose();
  }
}
