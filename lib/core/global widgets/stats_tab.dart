import 'package:flutter/material.dart';
import '../theme/colors.dart';

class StatsTab extends StatelessWidget {
  final String title;
  final String subtitle;
  const StatsTab({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,
      color: AppColors.grey,
      borderOnForeground: true,
      shadowColor: AppColors.black,
      child: Center(
        child: ListTile(
          contentPadding: const EdgeInsets.all(16),
          leading: Icon(
            Icons.storage_rounded,
            color: AppColors.black,
            size: 40,
          ),
          title: Text(
            title,
            style: TextStyle(
              color: AppColors.black,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          trailing: subtitle.isNotEmpty
              ? Text(
                  subtitle,
                  style: TextStyle(color: AppColors.black, fontSize: 16),
                )
              : null,
        ),
      ),
    );
  }
}