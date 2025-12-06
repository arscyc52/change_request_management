import 'package:get/get.dart';
import '../../core/theme/colors.dart';
import 'package:flutter/material.dart';

class DynamicTextField extends StatelessWidget {
  final String label;
  final TextEditingController? controller;
  final String? initialValue;
  final int maxLines;
  final bool isRequired;
  final double labelWidth;
  final bool readOnly;
  final Widget? suffixIcon;
  final bool isEmail;
  final bool isPassword;

  const DynamicTextField({
    super.key,
    required this.label,
    this.controller,
    this.initialValue,
    this.maxLines = 1,
    this.isRequired = false,
    this.labelWidth = 120,
    this.readOnly = false,
    this.suffixIcon,
    this.isEmail = false,
    this.isPassword = false,
  });

  @override
  Widget build(BuildContext context) {
    final bool effectiveReadOnly =
        readOnly || (initialValue != null && initialValue!.isNotEmpty);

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
            child: TextFormField(
              controller: controller,
              initialValue: controller == null ? initialValue : null,
              readOnly: effectiveReadOnly,
              maxLines: maxLines,
              cursorColor: AppColors.black,
              decoration: InputDecoration(
                border: InputBorder.none,
                contentPadding: const EdgeInsets.all(12),
                suffixIcon: suffixIcon,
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
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: const BorderSide(
                    color: AppColors.buttonColorerror,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(0),
                ),
                alignLabelWithHint: true,
                fillColor: AppColors.textField,
                filled: true,
                errorStyle: const TextStyle(height: 0, fontSize: 0),
              ),
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (value) {
                if (isRequired && (value == null || value.isEmpty)) {
                  return 'This field is required';
                }
                if (isEmail &&
                    value != null &&
                    value.isNotEmpty &&
                    !GetUtils.isEmail(value)) {
                  return 'Invalid email format';
                }
                if (isPassword &&
                    value != null &&
                    value.isNotEmpty &&
                    value.length < 6) {
                  return 'Password must be at least 6 characters';
                }
                return null;
              },
            ),
          ),
        ],
      ),
    );
  }
}
