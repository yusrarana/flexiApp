import 'package:flutter/material.dart';

import 'screens/google_ads_screen.dart';
import 'screens/google_map_screen.dart';
import 'screens/camscanner_screen.dart';
import 'screens/fingerprint_screen.dart';
import 'screens/audio_video_screen.dart';
import 'screens/video_record_screen.dart';
import 'screens/push_notification_screen.dart';
import 'screens/stripe_payment_screen.dart';
import 'screens/webview_screen.dart';
import 'screens/dark_theme_screen.dart';
import 'screens/localization_screen.dart';
import 'screens/qr_scanner_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("FlexiApp Features"),
        centerTitle: true,
      ),
      body: GridView.count(
        padding: const EdgeInsets.all(16),
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        children: [
          featureCard(context, "Google Ads", Icons.ad_units, GoogleAdsScreen()),

          featureCard(context, "Google Map", Icons.map, GoogleMapScreen()),

          featureCard(context, "Cam Scanner", Icons.document_scanner,
              CamScannerScreen()),

          featureCard(
              context, "Fingerprint", Icons.fingerprint, FingerprintScreen()),

          // FIXED HERE
          featureCard(
              context, "Audio Recorder", Icons.mic, AudioRecordScreen()),

          featureCard(
              context, "Video Recorder", Icons.videocam, VideoRecordScreen()),

          featureCard(context, "Push Notification", Icons.notifications,
              PushNotificationScreen()),

          featureCard(
              context, "Stripe Payment", Icons.payment, StripePaymentScreen()),

          featureCard(context, "WebView", Icons.web, WebViewScreen()),

          featureCard(
              context, "Dark Theme", Icons.dark_mode, DarkThemeScreen()),

          featureCard(
              context, "Localization", Icons.language, LocalizationScreen()),

          featureCard(
              context, "QR Scanner", Icons.qr_code_scanner, QRScannerScreen()),
        ],
      ),
    );
  }

  Widget featureCard(
      BuildContext context, String title, IconData icon, Widget screen) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => screen),
        );
      },
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.blue),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
