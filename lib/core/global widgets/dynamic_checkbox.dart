import 'package:change_request_management/core/theme/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DynamicCheckboxGroup extends StatelessWidget {
  final String label;
  final List<String> options;
  final RxList<String> selectedValues;
  final bool allowMultiple;
  final bool isRequired;
  final double labelWidth;
  final int itemsPerRow;

  const DynamicCheckboxGroup({
    super.key,
    required this.label,
    required this.options,
    required this.selectedValues,
    this.allowMultiple = true,
    this.isRequired = false,
    this.labelWidth = 120,
    this.itemsPerRow = 3,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: labelWidth,
            child: Padding(
              padding: const EdgeInsets.only(top: 12.0),
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.textField,
                borderRadius: BorderRadius.circular(0),
              ),
              child: Obx(
                () => Wrap(
                  spacing: 24,
                  runSpacing: 8,
                  children: options.map((option) {
                    final isSelected = selectedValues.contains(option);
                    return InkWell(
                      onTap: () => _toggleSelection(option),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: 24,
                            height: 24,
                            child: Checkbox(
                              fillColor: WidgetStateProperty.all(
                                AppColors.white,
                              ),
                              checkColor: AppColors.black,
                              value: isSelected,
                              onChanged: (_) => _toggleSelection(option),
                              materialTapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(option, style: const TextStyle(fontSize: 14)),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _toggleSelection(String value) {
    if (allowMultiple) {
      if (selectedValues.contains(value)) {
        selectedValues.remove(value);
      } else {
        selectedValues.add(value);
      }
    } else {
      selectedValues.clear();
      selectedValues.add(value);
    }
  }
}
