import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class RoleController extends GetxController {
  final horizontalController = ScrollController();
  final verticalController = ScrollController();
  final nameController = TextEditingController();
  final descriptionController = TextEditingController();
  final responsiblityOptions = [
    'Create Change Request',
    'Approve Change Request',
    'Implement Change Request',
    'Review Change Request',
  ];
  final selectedResponsibilities = <String>[].obs;

  final isloading = false.obs;

  final supabase = Supabase.instance.client;

  final formkey = GlobalKey<FormState>();

  @override
  void onInit() {
    super.onInit();
    fetchRoles();
  }

  final columns = [
    DataColumn(label: Text('Id')),
    DataColumn(label: Text('Name')),
    DataColumn(label: Text('Description')),
    DataColumn(label: Text('Responsibilities')),
  ];
  final rows = <DataRow>[].obs;

  void fetchRoles() async {
    final roles = await supabase.from('roles').select();
    debugPrint('Fetched roles: ${roles.toString()}');
    rows.addAll(
      List<DataRow>.generate(roles.length, (index) {
        final role = roles[index];
        return DataRow(
          cells: [
            DataCell(Text((index + 1).toString())),
            DataCell(Text(role['role_name'] ?? '')),
            DataCell(Text(role['role_description'] ?? 'N/A')),
            DataCell(Text(role['role_responsibility'] ?? '')),
          ],
        );
      }),
    );
  }

  void addRole() async {
    if (!formkey.currentState!.validate()) {
      return;
    }

    isloading.value = true;

    final newRole = DataRow(
      cells: [
        DataCell(Text((rows.length + 1).toString())),
        DataCell(Text(nameController.text)),
        DataCell(Text(descriptionController.text)),
        DataCell(Text(selectedResponsibilities.join(', '))),
      ],
    );

    final role = await supabase.from('roles').insert({
      'role_name': nameController.text,
      'role_description': descriptionController.text,
      'role_responsibility': selectedResponsibilities.join(', '),
    }).select();
    rows.add(newRole);

    isloading.value = false;
    debugPrint('Added role: ${role.toString()}');

    nameController.clear();
    descriptionController.clear();
    selectedResponsibilities.clear();
    rows.clear();
    fetchRoles();
  }

  @override
  void onClose() {
    nameController.dispose();
    descriptionController.dispose();
    horizontalController.dispose();
    verticalController.dispose();
    super.onClose();
  }
}
