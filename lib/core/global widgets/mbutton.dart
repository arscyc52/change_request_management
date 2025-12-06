import 'package:flutter/material.dart';

class MButton extends StatelessWidget {
  final Color bgcolor;
  final Color fgcolor;
  final String title;
  final VoidCallback function;
  final bool isEnabled;
  final bool isLoading;

  const MButton({
    super.key,
    required this.function,
    required this.title,
    required this.bgcolor,
    required this.fgcolor,
    this.isEnabled = true,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 0),
      child: ElevatedButton(
        onPressed: isEnabled ? function : null,
        style: ButtonStyle(
          enableFeedback: false,
          backgroundColor: WidgetStateProperty.all(bgcolor),
          foregroundColor: WidgetStateProperty.all(fgcolor),
          splashFactory: NoSplash.splashFactory,
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
          ),
          padding: WidgetStateProperty.all(
            const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
          ),
        ),
        child: isLoading
            ? SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  color: fgcolor,
                  strokeWidth: 2,
                ),
              )
            : Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }
}
