import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../meeso_view/dashboard/my_bottom_navigation_bar.dart';
import '../../resources/ImageAssets/ImageAssets.dart';
import '../dashboard/member_dashboard_screen.dart';

final splashProvider = StateNotifierProvider<SplashController, bool>((ref) {
  return SplashController();
});

class SplashController extends StateNotifier<bool> {
  SplashController() : super(false) {
    _init();
  }

  Future<void> _init() async {
    await Future.delayed(const Duration(seconds: 5));
    state = true;
  }
}

class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoaded = ref.watch(splashProvider);

    ref.listen<bool>(splashProvider, (prev, next) {
      if (next == true) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => MyBottomNavigationBar()),
        );
      }
    });

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              ImageAssets.sonikaBazarLogo, // Replace with your actual logo path
              height: 160,
            ),
            const SizedBox(height: 24),
            const Text(
              "Sonika Bazaar",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.black,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Your one-stop eCommerce destination",
              style: TextStyle(
                fontSize: 16,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 48),
            const CircularProgressIndicator(
              color: Colors.black,
            ),
            const SizedBox(height: 32),
            Image.network(
              'https://m.media-amazon.com/images/I/718gVU8ktKL._UF1000,1000_QL80_.jpg',
              height: 60,
            ),
            const SizedBox(height: 12),
            const Text(
              "Made in India",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
