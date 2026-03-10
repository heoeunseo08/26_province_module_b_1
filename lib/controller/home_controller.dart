import 'package:daily_tarot_module_b/screen/moon_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

String url = "https://ko.wikipedia.org/wiki/타로";

HomeController homeController =HomeController();
class HomeController {
  Future<void> setMoons() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setInt('moon_count', moonCount.value);
  }

  Future<void> loadMoons() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    moonCount.value = prefs.getInt("moon_count") ?? 10;
  }

  Future<void> urlContext() async {
    await launchUrl(Uri.parse(url));
  }
}
