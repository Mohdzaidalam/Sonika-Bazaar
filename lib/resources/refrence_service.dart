import 'package:app_links/app_links.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ReferralService {
  static final AppLinks _appLinks = AppLinks();

  static Future<void> initReferralListener() async {
    // ✅ Handle initial link when app opens from cold start
    final initialLink = await _appLinks.getInitialLink();
    if (initialLink != null) {
      _saveReferralId(initialLink);
    }

    // ✅ Listen for links while app is running
    _appLinks.uriLinkStream.listen((uri) {
      if (uri != null) {
        _saveReferralId(uri);
      }
    });
  }

  static Future<void> _saveReferralId(Uri uri) async {
    final prefs = await SharedPreferences.getInstance();
    final referralId = uri.queryParameters['referral_id'];
    if (referralId != null && referralId.isNotEmpty) {
      await prefs.setString('referral_id', referralId);
    }
  }

  static Future<String?> getReferralId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('referral_id');
  }
}
