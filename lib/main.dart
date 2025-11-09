import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() => runApp(XylophoneApp());

class XylophoneApp extends StatelessWidget {
  const XylophoneApp({super.key});

  void playSound({int soundNumber = 1}) async {
    final player = AudioPlayer();
    await player.play(AssetSource('note$soundNumber.wav'));
  }

  static const keyColors = [
    Colors.red,
    Colors.orange,
    Colors.yellow,
    Colors.green,
    Colors.teal,
    Colors.blue,
    Colors.purple,
  ];

  static const notes = [
    'do', 're', 'mi', 'fa', 'so', 'la', 'si',
  ];

  Widget buildKey({int index = 1}) =>
    Expanded(
      child: TextButton(
        style: TextButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
          ),
          backgroundColor: keyColors[index],
        ),
        onPressed: () {
          playSound(soundNumber: index + 1);
        },
        child: Text(
          notes[index].toUpperCase(),
          style: TextStyle(
            fontSize: 50.0,
            color: Colors.white,
          )),
      ),
    );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Xylophone'),
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
        ),
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: List<Widget>.generate(7, (index) => buildKey(index: index)),
          ),
        ),
      ),
    );
  }
}
