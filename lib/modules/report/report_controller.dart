import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReportController extends GetxController {
  
  final horizontalController = ScrollController();
  final verticalController = ScrollController();

  final datefrom = TextEditingController();
  final dateto = TextEditingController();
  final environment = TextEditingController();
  final impactedarea = TextEditingController();
  final status = TextEditingController();
  final type = TextEditingController();
  final priority = TextEditingController();
  final crfid = TextEditingController();

  final columns = <DataColumn>[
    const DataColumn(label: Text('Date From')),
    const DataColumn(label: Text('Date To')),
    const DataColumn(label: Text('Approved by')),
    const DataColumn(label: Text('Status')),
    const DataColumn(label: Text('Type')),
    const DataColumn(label: Text('Priority')),
    const DataColumn(label: Text('Environment')),
    const DataColumn(label: Text('Impacted Area')),
    const DataColumn(label: Text('Report')),
  ];

  final rows = <DataRow>[
    DataRow(
      cells: [
        DataCell(Text('2023-10-01')),
        DataCell(Text('2023-10-05')),
        DataCell(Text('John Doe')),
        DataCell(Text('Approved')),
        DataCell(Text('Bug Fix')),
        DataCell(Text('High')),
        DataCell(Text('Production Recovery')),
        DataCell(Text('Core Application')),
        DataCell(Icon(Icons.picture_as_pdf, color: Colors.red)),
      ],
    ),
    DataRow(
      cells: [
        DataCell(Text('2023-09-15')),
        DataCell(Text('2023-09-20')),
        DataCell(Text('Jane Smith')),
        DataCell(Text('Pending')),
        DataCell(Text('Feature Update')),
        DataCell(Text('Medium')),
        DataCell(Text('Disaster Recovery')),
        DataCell(Text('System Component')),
        DataCell(Icon(Icons.picture_as_pdf, color: Colors.red)),
      ],
    ),
  ];

  @override
  void onClose() {
    datefrom.dispose();
    dateto.dispose();
    environment.dispose();
    impactedarea.dispose();
    status.dispose();
    type.dispose();
    priority.dispose();
    crfid.dispose();
    horizontalController.dispose();
    verticalController.dispose();
    super.onClose();
  }
}
