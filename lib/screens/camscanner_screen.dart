import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class CamScannerScreen extends StatefulWidget {
  const CamScannerScreen({super.key});

  @override
  State<CamScannerScreen> createState() => _CamScannerScreenState();
}

class _CamScannerScreenState extends State<CamScannerScreen> {
  XFile? image;

  Future<void> pickImage() async {
    final picker = ImagePicker();

    final picked = await picker.pickImage(source: ImageSource.camera);

    if (picked != null) {
      setState(() {
        image = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("CamScanner")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: pickImage,
              child: const Text("Scan Document"),
            ),
            const SizedBox(height: 20),
            if (image != null)
              Image.file(
                File(image!.path),
                height: 200,
              ),
          ],
        ),
      ),
    );
  }
}
