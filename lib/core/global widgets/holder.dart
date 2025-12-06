import 'package:change_request_management/core/global%20widgets/global_widgets.dart';
import 'package:change_request_management/core/theme/colors.dart';
import 'package:flutter/material.dart';

class Holder extends StatelessWidget {
  final List<Widget> children;
  final String title;
  const Holder({super.key, required this.children, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: MAppbar(),
      body: Padding(
        padding: const EdgeInsets.only(left: 40, right: 40, bottom: 40),
        child: Column(
          children: [
            Header(title: title, isMainpage: false),
            Expanded(
              child: SingleChildScrollView(
                child: Column(children: [...children]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
