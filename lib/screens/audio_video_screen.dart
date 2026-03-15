import 'dart:io';
import 'package:flutter/material.dart';
import 'package:record/record.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:path_provider/path_provider.dart';

class AudioRecordScreen extends StatefulWidget {
  const AudioRecordScreen({super.key});

  @override
  State<AudioRecordScreen> createState() => _AudioRecordScreenState();
}

class _AudioRecordScreenState extends State<AudioRecordScreen> {
  final recorder = AudioRecorder();
  final player = AudioPlayer();

  bool recording = false;
  List<String> recordings = [];

  Future startRecording() async {
    if (await recorder.hasPermission()) {
      final dir = await getTemporaryDirectory();

      final path = "${dir.path}/${DateTime.now().millisecondsSinceEpoch}.m4a";

      await recorder.start(const RecordConfig(), path: path);

      setState(() {
        recording = true;
      });
    }
  }

  Future stopRecording() async {
    final path = await recorder.stop();

    if (path != null) {
      recordings.add(path);
    }

    setState(() {
      recording = false;
    });
  }

  void playAudio(String path) {
    player.play(DeviceFileSource(path));
  }

  void deleteAudio(int index) {
    File(recordings[index]).deleteSync();
    setState(() {
      recordings.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Audio Recorder")),
      body: Column(
        children: [
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: recording ? stopRecording : startRecording,
            child: Text(recording ? "Stop Recording" : "Start Recording"),
          ),
          const Divider(),
          const Text("Recorded Audio"),
          Expanded(
            child: ListView.builder(
              itemCount: recordings.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text("Audio ${index + 1}"),
                  leading: IconButton(
                    icon: const Icon(Icons.play_arrow),
                    onPressed: () {
                      playAudio(recordings[index]);
                    },
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      deleteAudio(index);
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
