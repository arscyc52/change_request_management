import 'package:change_request_management/core/theme/colors.dart';
import 'package:flutter/material.dart';

class DynamicDropdown extends StatelessWidget {
  final String label;
  final TextEditingController? controller;
  final List<String> options;
  final bool isRequired;
  final double labelWidth;
  final Function(String?)? onChanged;

  const DynamicDropdown({
    super.key,
    required this.label,
    this.controller,
    required this.options,
    this.isRequired = false,
    this.labelWidth = 120,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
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
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.textField,
                borderRadius: BorderRadius.circular(0),
              ),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return FormField<String>(
                    initialValue:
                        controller != null && controller!.text.isNotEmpty
                        ? controller!.text
                        : null,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (val) {
                      if (isRequired && (val == null || val.isEmpty)) {
                        return 'This field is required';
                      }
                      return null;
                    },
                    builder: (fieldState) {
                      return Container(
                        decoration: fieldState.hasError
                            ? BoxDecoration(
                                border: Border.all(
                                  color: AppColors.buttonColorerror,
                                  width: 1,
                                ),
                              )
                            : null,
                        child: DropdownMenu<String>(
                          controller: controller,
                          width: constraints.maxWidth,
                          menuStyle: MenuStyle(
                            backgroundColor: WidgetStateProperty.all(
                              AppColors.textField,
                            ),
                            fixedSize: WidgetStateProperty.all(
                              Size(constraints.maxWidth, double.infinity),
                            ),
                          ),
                          inputDecorationTheme: InputDecorationTheme(
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.all(12),
                            filled: true,
                            fillColor: Colors.transparent,
                          ),
                          onSelected: (value) {
                            if (controller != null) {
                              controller!.text = value ?? '';
                            }
                            fieldState.didChange(value);
                            if (onChanged != null) onChanged!(value);
                          },
                          enableSearch: false,
                          enableFilter: false,
                          requestFocusOnTap: false,
                          dropdownMenuEntries: options
                              .map(
                                (option) => DropdownMenuEntry<String>(
                                  value: option,
                                  label: option,
                                  // style: ButtonStyle(),
                                ),
                              )
                              .toList(),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
