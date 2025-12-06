import 'package:change_request_management/modules/home/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../../core/global widgets/global_widgets.dart';
import '../../core/theme/colors.dart';
// import 'package:change_request_management/core/utils/functions.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: MAppbar(),
      body: Stack(
        children: [
          Center(
            child: Image.asset(
              'assets/images/vrg_logo_bg.png',
              fit: BoxFit.fitWidth,
              opacity: const AlwaysStoppedAnimation(0.1),
            ),
          ),
          Row(
            children: [
              if (ResponsiveBreakpoints.of(context).isDesktop ||
                  ResponsiveBreakpoints.of(context).isTablet)
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Container(
                    width: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: AppColors.primary,
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 10),
                        IconButton(
                          tooltip: 'Dashboard',
                          onPressed: () => controller.navigateToPage(0),
                          icon: Icon(
                            Icons.dashboard,
                            color: AppColors.white,
                            size: 30,
                          ),
                        ),
                        const SizedBox(height: 10),
                        PopupMenuButton<String>(
                          tooltip: 'Administration',
                          icon: Icon(
                            Icons.admin_panel_settings_outlined,
                            color: AppColors.white,
                            size: 30,
                          ),
                          color: AppColors.primary,
                          onSelected: (value) {
                            if (value == 'User Management') {
                              controller.navigateToPage(1);
                            } else if (value == 'Role Management') {
                              controller.navigateToPage(2);
                            }
                          },
                          itemBuilder: (context) => [
                            PopupMenuItem(
                              value: 'User Management',
                              child: Text(
                                'User Management',
                                style: TextStyle(color: AppColors.white),
                              ),
                            ),
                            PopupMenuDivider(color: AppColors.white),
                            PopupMenuItem(
                              value: 'Role Management',
                              child: Text(
                                'Role Management',
                                style: TextStyle(color: AppColors.white),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        IconButton(
                          tooltip: 'Report',
                          onPressed: () => controller.navigateToPage(3),
                          icon: Icon(
                            Icons.storage_rounded,
                            color: AppColors.white,
                            size: 30,
                          ),
                        ),
                        const SizedBox(height: 10),
                        IconButton(
                          tooltip: 'CRF Status',
                          onPressed: () => controller.navigateToPage(4),
                          icon: Icon(
                            Icons.data_usage_rounded,
                            color: AppColors.white,
                            size: 30,
                          ),
                        ),
                        Spacer(),
                        Divider(color: AppColors.white),
                        IconButton(
                          tooltip: 'LOGOUT',
                          onPressed: () => controller.authController.logout(),
                          icon: Icon(
                            Icons.logout,
                            color: AppColors.white,
                            size: 30,
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                ),
              Expanded(
                child: PageView(
                  allowImplicitScrolling: false,
                  controller: controller.pageController,
                  physics: NeverScrollableScrollPhysics(),
                  onPageChanged: (value) {
                    controller.pageIndex.value = value;
                  },
                  children: controller.pages,
                ),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () => controller.newFormDialog(),
        child: const Icon(Icons.add, color: Colors.white, size: 40),
      ),
    );
  }
}
