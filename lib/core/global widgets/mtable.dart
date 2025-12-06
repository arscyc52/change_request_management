import 'package:flutter/material.dart';
import '../theme/colors.dart';

class Mtable extends StatelessWidget {
  final List<DataColumn> columns;
  final List<DataRow> rows;
  final ScrollController? horizontalController;
  final ScrollController? verticalController;

  const Mtable({
    super.key,
    required this.columns,
    required this.rows,
    this.horizontalController,
    this.verticalController,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.black, width: 1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Scrollbar(
        controller: horizontalController,
        // thumbVisibility: true,
        // trackVisibility: true,
        child: SingleChildScrollView(
          controller: horizontalController,
          scrollDirection: Axis.horizontal,
          child: Scrollbar(
            controller: verticalController,
            // thumbVisibility: true,
            // trackVisibility: true,
            child: SingleChildScrollView(
              controller: verticalController,
              scrollDirection: Axis.vertical,
              child: DataTable(
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.black, width: 1),
                  borderRadius: BorderRadius.circular(8),
                ),
                dataRowColor: WidgetStateProperty.all(AppColors.table),
                headingRowColor: WidgetStateProperty.all(AppColors.table),
                dataTextStyle: TextStyle(color: AppColors.black, fontSize: 14),
                headingTextStyle: TextStyle(
                  color: AppColors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                border: TableBorder(
                  horizontalInside: BorderSide(
                    color: AppColors.black,
                    width: 1,
                  ),
                  verticalInside: BorderSide(color: AppColors.black, width: 1),
                ),
                columns: columns,
                rows: rows,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
