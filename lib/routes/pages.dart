import 'package:change_request_management/modules/approval%20HOD-2/approval_hod_2_view.dart';

import '../modules/approval CEO/approval_ceo_view.dart';
import '../modules/approval HOD-1/approval_hod_1_view.dart';
import '../modules/form root/form_root_view.dart';
import '../modules/implementation-details/implementation_details_view.dart';
import '../modules/initiator-1/initiator_1_view.dart';
import '../modules/status/status_view.dart';
import 'routes.dart';
import 'package:get/get.dart';
import '../modules/home/home_view.dart';
import '../modules/auth/auth_view.dart';
import '../modules/dashboard/dashboard_view.dart';
import '../modules/user/user_view.dart';
import '../../modules/role/role_view.dart';
import '../../modules/report/report_view.dart';

class AppPages {
  static final routes = [
    GetPage(name: AppRoutes.login, page: () => AuthView()),

    GetPage(name: AppRoutes.dashboard, page: () => DashboardView()),
    GetPage(name: AppRoutes.home, page: () => HomeView()),
    GetPage(name: AppRoutes.user, page: () => UserView()),
    GetPage(name: AppRoutes.role, page: () => RoleView()),
    GetPage(name: AppRoutes.report, page: () => ReportView()),
    GetPage(name: AppRoutes.status, page: () => StatusView()),
    
    GetPage(name: AppRoutes.formRoot, page: () => FormRootView()),

    GetPage(name: AppRoutes.initiator1, page: () => const Initiator1View()),

    GetPage(name: AppRoutes.approverHOD1, page: () => const ApprovalHod1View()),
    GetPage(name: AppRoutes.approvalCEO, page: () => const ApprovalCeoView()),

    GetPage(name: AppRoutes.implementationDetails, page: () => const ImplementationDetailsView()),
    GetPage(name: AppRoutes.approverHOD2, page: () => const ApprovalHod2View()),
  ];

  static const initial = AppRoutes.login;
}
