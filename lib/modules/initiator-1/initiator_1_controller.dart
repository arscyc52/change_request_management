import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../user/user_model.dart';

class Initiator1Controller extends GetxController {
  final supabase = Supabase.instance.client;
  final formKey = GlobalKey<FormState>();

  List<Map<String, dynamic>> values = <Map<String, dynamic>>[].obs;
  List<Map<String, dynamic>> response = <Map<String, dynamic>>[].obs;

  final TextEditingController changeOutcomeController = TextEditingController();
  final TextEditingController otherDetailsController = TextEditingController();
  final RxList<String> changeTypeOptions = <String>[].obs;
  final changeTypeController = TextEditingController();
  final actionRequiredController = TextEditingController();

  final associatedResourcesOptions = <String>[].obs;
  final associatedResourcesController = TextEditingController();

  final actionImpactController = TextEditingController();
  final changeJustificationController = TextEditingController();

  final productionCriticalImpact1Controller = TextEditingController();
  final productionCriticalImpact2Controller = TextEditingController();
  final uatDateController = TextEditingController();
  final RxList<String> uatSignedOffOptions = <String>[].obs;
  final uatSignedOffController = TextEditingController();

  void addActivity(Function(Map<String, String>)? onSave) {
    // debugPrint('Values count: ${values.length}');
    // debugPrint('UAT Date: ${uatDateController.text}');

    if (!formKey.currentState!.validate()) {
      return;
    }

    if (onSave != null) {
      onSave({
        'changeType': changeTypeController.text,
        'changeOutcome': changeOutcomeController.text,
        'otherDetails': otherDetailsController.text,
        'actionRequired': actionRequiredController.text,
        'associatedResources': associatedResourcesController.text,
        'actionImpact': actionImpactController.text,
        'changeJustification': changeJustificationController.text,
        'productionCriticalImpact1': productionCriticalImpact1Controller.text,
        'productionCriticalImpact2': productionCriticalImpact2Controller.text,
        'uatDate': uatDateController.text,
        'uatSignedOff': uatSignedOffController.text,
      });
      clearForm();
    } else {
      Get.back();
    }
  }

  void clearForm() {
    changeOutcomeController.clear();
    changeTypeController.clear();
    otherDetailsController.clear();
    actionRequiredController.clear();
    associatedResourcesController.clear();
    actionImpactController.clear();
    changeJustificationController.clear();
    productionCriticalImpact1Controller.clear();
    productionCriticalImpact2Controller.clear();
    uatDateController.clear();
    uatSignedOffController.clear();
  }

  void fetchData() async {
    response = await supabase.from('users').select();
    // debugPrint('Fetched users: $response');
    final users = (response as List<dynamic>)
        .map((e) => UserModel.fromJson(e as Map<String, dynamic>))
        .toList();
    for (var user in users) {
      associatedResourcesOptions.add(user.name);
    }

    values = await supabase
        .from('list_items')
        .select('list_name, list_type, id')
        .filter(
          'list_name',
          'in',
          '("change_impact","change_type","uat_sign_off_attached")',
        );

    // debugPrint('Fetched list items: $values');

    for (var item in values as List<dynamic>) {
      final listName = item['list_name'];
      final listType = item['list_type'];
      switch (listName) {
        case 'change_type':
          changeTypeOptions.add(listType);
        case 'uat_sign_off_attached':
          uatSignedOffOptions.add(listType);
          break;
        default:
          break;
      }
    }
  }

  @override
  void onInit() {
    fetchData();
    super.onInit();
  }

  @override
  void onClose() {
    changeOutcomeController.dispose();
    otherDetailsController.dispose();
    actionRequiredController.dispose();
    associatedResourcesController.dispose();
    actionImpactController.dispose();
    changeJustificationController.dispose();
    productionCriticalImpact1Controller.dispose();
    productionCriticalImpact2Controller.dispose();
    uatDateController.dispose();
    super.onClose();
  }
}
