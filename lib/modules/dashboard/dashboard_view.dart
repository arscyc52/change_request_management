import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../modules/dashboard/dashboard_controller.dart';
import '../../core/global widgets/global_widgets.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = [
      Obx(
        () => StatsTab(
          title: 'Total Change Requests',
          subtitle: controller.totalChangeRequests.string,
        ),
      ),
      Obx(
        () => StatsTab(
          title: 'Pending Approval',
          subtitle: controller.pendingApproval.string,
        ),
      ),
      Obx(
        () => StatsTab(
          title: 'CRF Approved',
          subtitle: controller.crfApproved.string,
        ),
      ),
      Obx(
        () => StatsTab(
          title: 'CRF Rejected',
          subtitle: controller.crfRejected.string,
        ),
      ),
      Obx(
        () => StatsTab(
          title: 'CRF Implemented',
          subtitle: controller.crfImplemented.string,
        ),
      ),
      Obx(
        () => StatsTab(
          title: 'Implementation Successful',
          subtitle: controller.implementationSuccesfull.string,
        ),
      ),
      Obx(
        () => StatsTab(
          title: 'Implementation Failed/Rolled Back',
          subtitle: controller.implementationRolledBack.string,
        ),
      ),
      Obx(
        () => StatsTab(
          title: 'Pending Review',
          subtitle: controller.pendingReview.string,
        ),
      ),
      Obx(
        () => StatsTab(
          title: 'CRF Completed',
          subtitle: controller.crfCompleted.string,
        ),
      ),
    ];

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(left: 40, right: 40, bottom: 40),
        child: Column(
          children: [
            Header(title: 'Dashboard', isMainpage: true),
            const SizedBox(height: 20),
            LayoutBuilder(
              builder: (context, constraints) {
                int crossAxisCount = 2;
                double aspectRatio = 2.8;

                if (constraints.maxWidth < 700) {
                  crossAxisCount = 1;
                  aspectRatio = 3.5;
                } else if (constraints.maxWidth < 1100) {
                  crossAxisCount = 2;
                  aspectRatio = 2.8;
                } else {
                  crossAxisCount = 3;
                  aspectRatio = 2.5;
                }

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: stats.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 50,
                    mainAxisSpacing: 24,
                    childAspectRatio: aspectRatio,
                  ),
                  itemBuilder: (context, index) => stats[index],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
