import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'dashboard_model.dart';

class DashboardController extends GetxController {
  final totalChangeRequests = 0.obs;
  final pendingApproval = 0.obs;
  final crfApproved = 0.obs;
  final crfRejected = 0.obs;
  final crfImplemented = 0.obs;
  final implementationSuccesfull = 0.obs;
  final implementationRolledBack = 0.obs;
  final pendingReview = 0.obs;
  final crfCompleted = 0.obs;

  final supabase = Supabase.instance.client;

  @override
  void onInit() {
    fetchDashboardStats();
    super.onInit();
  }

  void fetchDashboardStats() async {
    final response = await supabase.from('vw_dashboard').select().single();
    final stats = DashboardStats.fromJson(response);
    // debugPrint('Dashboard Stats: ${stats.toJson()}');
    totalChangeRequests.value = stats.totalCrf;
    pendingApproval.value = stats.pendingApproval;
    crfApproved.value = stats.crfApproved;
    crfRejected.value = stats.crfRejected;
    crfImplemented.value = stats.crfImplemented;
    implementationSuccesfull.value = stats.implementationSuccessfull;
    implementationRolledBack.value = stats.implementationRollback;
    pendingReview.value = stats.pendingReview;
    crfCompleted.value = stats.crfCompleted;
  }
}
