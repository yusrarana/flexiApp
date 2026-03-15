import 'dart:io';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:video_player/video_player.dart';

class VideoRecordScreen extends StatefulWidget {
  const VideoRecordScreen({super.key});

  @override
  State<VideoRecordScreen> createState() => _VideoRecordScreenState();
}

class _VideoRecordScreenState extends State<VideoRecordScreen> {
  CameraController? controller;

  List<String> videos = [];

  @override
  void initState() {
    super.initState();
    initCamera();
  }

  Future initCamera() async {
    final cameras = await availableCameras();

    controller = CameraController(
      cameras[0],
      ResolutionPreset.medium,
    );

    await controller!.initialize();

    setState(() {});
  }

  Future startRecording() async {
    await controller!.startVideoRecording();
  }

  Future stopRecording() async {
    final file = await controller!.stopVideoRecording();

    videos.add(file.path);

    setState(() {});
  }

  void deleteVideo(int index) {
    File(videos[index]).deleteSync();

    setState(() {
      videos.removeAt(index);
    });
  }

  void playVideo(String path) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VideoPlayerScreen(path: path),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (controller == null || !controller!.value.isInitialized) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Video Recorder")),
      body: Column(
        children: [
          AspectRatio(
            aspectRatio: controller!.value.aspectRatio,
            child: CameraPreview(controller!),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: startRecording,
                child: const Text("Start"),
              ),
              const SizedBox(width: 20),
              ElevatedButton(
                onPressed: stopRecording,
                child: const Text("Stop"),
              ),
            ],
          ),
          const Divider(),
          const Text("Recorded Videos"),
          Expanded(
            child: ListView.builder(
              itemCount: videos.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text("Video ${index + 1}"),
                  leading: IconButton(
                    icon: const Icon(Icons.play_arrow),
                    onPressed: () {
                      playVideo(videos[index]);
                    },
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      deleteVideo(index);
                    },
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}

class VideoPlayerScreen extends StatefulWidget {
  final String path;

  const VideoPlayerScreen({super.key, required this.path});

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  VideoPlayerController? player;

  @override
  void initState() {
    super.initState();

    player = VideoPlayerController.file(File(widget.path))
      ..initialize().then((_) {
        setState(() {});
        player!.play();
      });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Video Player")),
      body: Center(
        child: player!.value.isInitialized
            ? AspectRatio(
                aspectRatio: player!.value.aspectRatio,
                child: VideoPlayer(player!),
              )
            : const CircularProgressIndicator(),
      ),
    );
  }
}
