import 'dart:math';

import 'package:app_links/app_links.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:provider/provider.dart';
import 'package:rechargeapp/authentication/authentication_provider.dart';
import 'package:rechargeapp/provider/business_api_provider.dart';
import 'package:rechargeapp/provider/ecomerce_prvider.dart';
import 'package:rechargeapp/provider/theme_changer.dart';
import 'package:rechargeapp/resources/refrence_service.dart';
// import 'package:rechargeapp/resources/referral_services.dart';
import 'package:rechargeapp/view/splash_screen/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' as riverpod;
import 'package:provider/provider.dart' as provider;
import 'package:get/get.dart';

import 'firebase_options.dart';
void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await ReferralService.initReferralListener();

   Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
    riverpod.ProviderScope(
      child: provider.MultiProvider(
        providers: [
          provider.ChangeNotifierProvider(create: (_) => ThemeNotifier()),
          provider.ChangeNotifierProvider(create: (_) => AuthenticationProvider()),
          provider.ChangeNotifierProvider(create: (_) => BusinessApiProvider()),
          provider.ChangeNotifierProvider(create: (_) => EcomerceProvider()),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

final splashProvider = StateNotifierProvider<SplashController, bool>((ref) {
  return SplashController();
});

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}