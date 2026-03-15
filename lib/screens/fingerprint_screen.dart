import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';

class FingerprintScreen extends StatefulWidget {
  const FingerprintScreen({super.key});

  @override
  State<FingerprintScreen> createState() => _FingerprintScreenState();
}

class _FingerprintScreenState extends State<FingerprintScreen> {
  final LocalAuthentication auth = LocalAuthentication();
  String message = "Press button to authenticate";

  Future authenticate() async {
    try {
      bool canCheck = await auth.canCheckBiometrics;

      if (!canCheck) {
        setState(() {
          message = "Biometric not available on this device";
        });
        return;
      }

      bool authenticated = await auth.authenticate(
        localizedReason: "Scan your fingerprint to continue",
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );

      if (authenticated) {
        setState(() {
          message = "Authentication Successful ✅";
        });
      } else {
        setState(() {
          message = "Authentication Failed ❌";
        });
      }
    } catch (e) {
      setState(() {
        message = "Error: $e";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Fingerprint Authentication"),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.fingerprint, size: 100),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: authenticate,
                child: const Text("Authenticate"),
              ),
              const SizedBox(height: 20),
              Text(
                message,
                style: const TextStyle(fontSize: 18),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
