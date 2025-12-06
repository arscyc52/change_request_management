import 'package:change_request_management/modules/form%20root/form_root_controller.dart';
import 'package:get/get.dart';
import '../../modules/approval%20CEO/approval_ceo_controller.dart';
import '../../modules/approval%20HOD-1/approval_hod_1_controller.dart';
import '../../modules/implementation-details/implementation_details_controller.dart';
import '../../modules/initiator-1/initiator_1_controller.dart';
import '../../modules/approval HOD-2/approval_hod_2_controller.dart';
import '../../modules/status/status_controller.dart';
import '../../modules/auth/auth_controller.dart';
import '../../modules/home/home_controller.dart';
import '../../modules/dashboard/dashboard_controller.dart';
import '../../modules/user/user_controller.dart';
import '../../modules/role/role_controller.dart';
import '../../modules/report/report_controller.dart';

class Appbindings extends Bindings {
  @override
  void dependencies() {

    Get.lazyPut(() => AuthController(), fenix: true);
    Get.lazyPut(() => HomeController(), fenix: true);
    Get.lazyPut(() => DashboardController(), fenix: true);
    Get.lazyPut(() => UserController(), fenix: true);
    Get.lazyPut(() => RoleController(), fenix: true);
    Get.lazyPut(() => ReportController(), fenix: true);
    Get.lazyPut(() => StatusController(), fenix: true);

    Get.lazyPut(() => FormRootController(), fenix: true);

    Get.lazyPut(() => Initiator1Controller(), fenix: true);

    Get.lazyPut(() => ApprovalHod1Controller(), fenix: true);
    Get.lazyPut(() => ApprovalCeoController(), fenix: true);

    Get.lazyPut(() => ImplementationDetailsController(), fenix: true);
    Get.lazyPut(() => ApprovalHod2Controller(), fenix: true);
  }
}
