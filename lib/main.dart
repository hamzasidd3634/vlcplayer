import 'package:flutter/material.dart';
import 'package:flutter_vlc_player/flutter_vlc_player.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter VLC Demo',
      theme: ThemeData(
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  VlcPlayerController? _videoPlayerController;
  final TextEditingController _textEditingController = TextEditingController();

  @override
  void dispose() {
    _videoPlayerController?.dispose();
    super.dispose();
  }

  void _playNewUrl() {
    final enteredUrl = _textEditingController.text.trim();
    if (enteredUrl.isEmpty) return;

    // Dispose old controller if exists
    _videoPlayerController?.dispose();

    // Create a new controller with the entered URL
    setState(() {
      _videoPlayerController = VlcPlayerController.network(
        enteredUrl,
        hwAcc: HwAcc.full,
        autoPlay: true,
        options: VlcPlayerOptions(),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("VLC Player Controls")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _textEditingController,
              decoration: InputDecoration(
                labelText: "Enter Stream URL",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _playNewUrl,
              child: Text("Load & Play"),
            ),
            const SizedBox(height: 20),
            if (_videoPlayerController != null) ...[
              Expanded(
                child: VlcPlayer(
                  controller: _videoPlayerController!,
                  aspectRatio: 16 / 9,
                  placeholder: Center(child: CircularProgressIndicator()),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => _videoPlayerController?.play(),
                    child: Text("Play"),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () => _videoPlayerController?.pause(),
                    child: Text("Pause"),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () => _videoPlayerController?.stop(),
                    child: Text("Stop"),
                  ),
                ],
              ),
            ]
          ],
        ),
      ),
    );
  }
}
