import 'package:change_request_management/core/bindings/bindings.dart';
import 'package:change_request_management/core/theme/apptheme.dart';
import 'package:change_request_management/core/theme/responsive_setup.dart';
import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/flutter_web_plugins.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'routes/pages.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future main() async {
  usePathUrlStrategy();

  await GetStorage.init();

  await Supabase.initialize(
    url: 'http://192.168.107.121:8000',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJyb2xlIjoiYW5vbiIsImlhdCI6MTc1OTIzNTY4OCwiZXhwIjoyMDc0ODExNjg4fQ.hTCXSd9pOW9JgNPeqjeMp4w8gmec1alDWeEBYZRyasA',
  );

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      builder: ResponsiveSetup().responsive,
      theme: Apptheme().apptheme,
      title: "Change Request Management",
      debugShowCheckedModeBanner: false,
      getPages: AppPages.routes,
      initialRoute: AppPages.initial,
      initialBinding: Appbindings(),
    );
  }
}
