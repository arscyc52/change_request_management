import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart';
import 'package:get/get.dart';
import '../../core/theme/colors.dart';
import 'package:flutter/material.dart' hide DatePickerTheme;

class DynamicDateTimePicker extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final double labelWidth;
  final Widget? suffixIcon;
  final Function(DateTime)? onSelected;
  final bool isTime;
  final bool isDate;
  final bool isDateTime;
  final bool isRequired;

  const DynamicDateTimePicker({
    super.key,
    required this.label,
    required this.controller,
    this.labelWidth = 120,
    this.suffixIcon,
    this.onSelected,
    this.isTime = false,
    this.isDate = false,
    this.isDateTime = false,
    this.isRequired = false,
  });

  Future<void> _selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: Get.context!,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      final formattedTime = picked.format(Get.context!);
      controller.text = formattedTime;

      final now = DateTime.now();
      final dateTime = DateTime(
        now.year,
        now.month,
        now.day,
        picked.hour,
        picked.minute,
      );
      onSelected?.call(dateTime);
    }
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: Get.context!,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (picked != null) {
      final formattedDate =
          "${picked.day.toString().padLeft(2, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.year}";
      controller.text = formattedDate;
      onSelected?.call(picked);
    }
  }

  Future<void> _selectDateandTime() async {
    final DateTime? picked = await DatePicker.showDateTimePicker(
      Get.context!,
      showTitleActions: true,
      minTime: DateTime(2000),
      maxTime: DateTime(2101),
      currentTime: DateTime.now(),
      theme: DatePickerTheme(
        headerColor: AppColors.primary,
        backgroundColor: AppColors.white,
        itemStyle: const TextStyle(
          color: AppColors.black,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
        doneStyle: const TextStyle(color: AppColors.white, fontSize: 16),
        cancelStyle: const TextStyle(color: AppColors.white, fontSize: 16),
      ),
    );

    if (picked != null) {
      final formattedDate =
          "${picked.day.toString().padLeft(2, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.year} ${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}";
      controller.text = formattedDate;
      onSelected?.call(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: labelWidth,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: FormField<String>(
              initialValue: controller.text.isNotEmpty ? controller.text : null,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (val) {
                if (isRequired && (val == null || val.isEmpty)) {
                  return 'This field is required';
                }
                return null;
              },
              builder: (fieldState) {
                return InkWell(
                  onTap: () async {
                    if (isTime) {
                      await _selectTime();
                    } else if (isDateTime) {
                      await _selectDateandTime();
                    } else {
                      await _selectDate();
                    }
                    fieldState.didChange(controller.text);
                  },
                  child: AbsorbPointer(
                    child: TextFormField(
                      controller: controller,
                      readOnly: true,
                      cursorColor: AppColors.black,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: fieldState.hasError
                                ? AppColors.buttonColorerror
                                : Colors.transparent,
                          ),
                          borderRadius: BorderRadius.circular(0),
                        ),
                        contentPadding: const EdgeInsets.all(12),
                        suffixIcon:
                            suffixIcon ??
                            Icon(
                              isTime ? Icons.access_time : Icons.calendar_today,
                            ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: const BorderSide(color: AppColors.black),
                          borderRadius: BorderRadius.circular(0),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: AppColors.buttonColorerror,
                          ),
                          borderRadius: BorderRadius.circular(0),
                        ),
                        fillColor: AppColors.textField,
                        filled: true,
                        errorStyle: const TextStyle(height: 0, fontSize: 0),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
