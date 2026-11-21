import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:metkart_vendor/features/api/pre.service.dart';

import 'core/theme/app_theme.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await PrefService.init();
  await PrefService.init();
  runApp(const MetKartVendorApp());
}

class MetKartVendorApp extends StatelessWidget {
  const MetKartVendorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'MetKart Vendor',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
    );
  }
}
