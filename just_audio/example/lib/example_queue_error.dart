import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  MyAppState createState() => MyAppState();
}

class MyAppState extends State<MyApp> {
  final _player = AudioPlayer();
  static final _playlist = [
    AudioSource.uri(
      Uri.parse("https://s3.amazonaws.com/scifri-episodes/scifri20181123-episode.mp3"),
    ),
    AudioSource.uri(Uri.parse("https://s3.amazonaws.com/scifri-segments/scifri201711241.mp3")),
    AudioSource.uri(
      Uri.parse("asset:///audio/nature.mp3"),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    /// This emits [null, 0, 2] instead of [null, null, 2] as expected, which is a bug.
    _player.currentIndexStream.distinct().listen((index) {
      log("_init(): currentIndexStream: currentIndex: $index");
    });
    await _player.setAudioSources(_playlist, initialIndex: 2);
  }

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }
}
