import 'package:fimber/fimber.dart';
import 'package:url_launcher/url_launcher.dart';

abstract class AppUrlLauncher {
  static Future<void> launch(String url) async {
    try {
      final uri = Uri.parse(url);
      if (!await canLaunchUrl(uri)) {
        Fimber.e('Could not launch $url');
      }

      final bool launched = await launchUrl(
        uri,
        mode: LaunchMode.externalNonBrowserApplication,
      );

      if (!launched) {
        await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        );
      }
    } catch (e, st) {
      Fimber.e('Error launching URL: $e', stacktrace: st);
    }
  }
}
