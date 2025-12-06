import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/services/snackbar_service.dart';
import 'user_model.dart';

class UserController extends GetxController {
  final horizontalController = ScrollController();
  final verticalController = ScrollController();
  final supabase = Supabase.instance.client;
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final designationController = TextEditingController();
  final departmentController = TextEditingController();
  final roleController = TextEditingController();
  final authId = ''.obs;
  final roleId = ''.obs;

  List<Map<String, dynamic>> supabaseRoles = <Map<String, dynamic>>[].obs;
  List<Map<String, dynamic>> values = <Map<String, dynamic>>[].obs;

  final RxList<String> roles = <String>[].obs;
  final columns = [
    DataColumn(label: Text('Id')),
    DataColumn(label: Text('Name')),
    DataColumn(label: Text('Role')),
    DataColumn(label: Text('Designation')),
    DataColumn(label: Text('Department')),
  ];

  final RxList<String> department = <String>[].obs;

  final List<DataRow> rows = <DataRow>[].obs;

  final formkey = GlobalKey<FormState>();
  final isloading = false.obs;

  void addUser() async {
    if (!formkey.currentState!.validate()) {
      return;
    }

    isloading.value = true;

    try {
      await supabase.auth
          .signUp(
            password: passwordController.text,
            email: emailController.text,
            data: {
              'name': nameController.text,
              'role': roleController.text,
              'designation': designationController.text,
              'department': departmentController.text,
            },
          )
          .then((value) {
            debugPrint('User signed up: ${value.user?.id}');
            authId.value = value.user?.id ?? '';
          })
          .catchError((error) {
            debugPrint('Error signing up user: $error');
            SnackbarService.showError('Error: ${error.toString()}');
          });

      await supabase.from('users').insert({
        'email': emailController.text,
        'password': passwordController.text,
        'username': nameController.text,
        'role': supabaseRoles
            .firstWhere(
              (value) => value['role_name'] == roleController.text,
            )['role_id']
            .toString(),
        'designation': designationController.text,
        'department': values
            .firstWhere(
              (value) => value['list_type'] == departmentController.text,
            )['id']
            .toString(),
        'auth_id': authId.value,
      });
      rows.add(
        DataRow(
          cells: [
            DataCell(Text((rows.length + 1).toString())),
            DataCell(Text(nameController.text)),
            DataCell(Text(roleController.text)),
            DataCell(Text(designationController.text)),
            DataCell(Text(departmentController.text)),
          ],
        ),
      );
      SnackbarService.showSuccess('User added successfully');
      nameController.clear();
      emailController.clear();
      passwordController.clear();
      designationController.clear();
      roleController.clear();
      departmentController.clear();
    } catch (e) {
      debugPrint('Error adding user: $e');
      SnackbarService.showError('Error: ${e.toString()}');
    } finally {
      isloading.value = false;
    }
  }

  void fetchUsers() async {
    supabaseRoles = await supabase.from('roles').select();
    // debugPrint('Fetched roles: ${supabaseRoles.toList()}');

    for (var role in supabaseRoles as List<dynamic>) {
      roles.add(role['role_name']);
    }

    values = await supabase
        .from('list_items')
        .select('list_name, list_type, id');

    final departments = values
        .where((item) => item['list_name'] == 'department')
        .map<String>((item) => item['list_type'] as String)
        .toList();
    department.addAll(departments);
    final List<UserModel> users =
        (await supabase.from('users_with_roles').select())
            .map((item) => UserModel.fromJson(item))
            .toList();

    rows.addAll(
      List<DataRow>.generate(users.length, (index) {
        // final user = users[index];
        return DataRow(
          cells: [
            DataCell(Text((index + 1).toString())),
            DataCell(Text(users[index].name)),
            DataCell(Text(users[index].role)),
            DataCell(Text(users[index].designation)),
            DataCell(Text(users[index].department)),
          ],
        );
      }),
    );
  }

  @override
  void onClose() {
    passwordController.dispose();
    nameController.dispose();
    emailController.dispose();
    designationController.dispose();
    roleController.dispose();
    horizontalController.dispose();
    verticalController.dispose();
    departmentController.dispose();
    super.onClose();
  }

  @override
  void onInit() {
    fetchUsers();
    super.onInit();
  }
}
