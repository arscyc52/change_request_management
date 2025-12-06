import 'package:responsive_framework/responsive_framework.dart';

class ResponsiveSetup {
  // ignore: prefer_function_declarations_over_variables
  final responsive = (context, child) => ResponsiveBreakpoints.builder(
    child: child!,
    breakpoints: [
      const Breakpoint(start: 0, end: 650, name: MOBILE),
      const Breakpoint(start: 651, end: 1100, name: TABLET),
      const Breakpoint(start: 1101, end: double.infinity, name: DESKTOP),
    ],
  );
}
