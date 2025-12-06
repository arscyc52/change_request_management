import 'package:change_request_management/core/services/storage_service.dart';
import 'package:flutter/material.dart';
import '../theme/colors.dart';

class MAppbar extends StatelessWidget implements PreferredSizeWidget {
  const MAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    final username = StorageService.getUsername() ?? 'User';

    return AppBar(
      title: Text(
        'Change Request Form Management',
        style: TextStyle(color: AppColors.white),
      ),
      centerTitle: true,
      backgroundColor: AppColors.primary,
      leading: Center(
        child: Text(
          username,
          style: TextStyle(
            color: AppColors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      leadingWidth: 100,
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: Badge(
            backgroundColor: AppColors.white,
            label: Text(
              '3',
              style: TextStyle(color: AppColors.primary, fontSize: 12),
            ),
            child: PopupMenuButton<String>(
              borderRadius: BorderRadius.circular(0),
              color: AppColors.white,
              onSelected: (String value) {
                // Handle notification selection
              },
              itemBuilder: (BuildContext context) {
                return [
                  PopupMenuItem<String>(
                    value: 'notification1',
                    child: ListTile(
                      leading: Icon(Icons.circle, color: Colors.blue, size: 8),
                      title: Text('New change request submitted'),
                      subtitle: Text('2 minutes ago'),
                    ),
                  ),
                  PopupMenuItem<String>(
                    value: 'notification2',
                    child: ListTile(
                      leading: Icon(Icons.circle, color: Colors.blue, size: 8),
                      title: Text('Request #123 approved'),
                      subtitle: Text('1 hour ago'),
                    ),
                  ),
                  PopupMenuItem<String>(
                    value: 'notification3',
                    child: ListTile(
                      leading: Icon(Icons.circle, color: Colors.blue, size: 8),
                      title: Text('Request #124 needs review'),
                      subtitle: Text('3 hours ago'),
                    ),
                  ),
                ];
              },
              icon: Icon(
                Icons.notifications_none,
                color: AppColors.white,
                size: 30,
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
