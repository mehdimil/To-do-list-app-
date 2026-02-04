import 'dart:async';
import 'package:flutter/material.dart';

class TimerPage extends StatefulWidget {
  const TimerPage({super.key});

  @override
  State<TimerPage> createState() => _TimerPageState();
}

class _TimerPageState extends State<TimerPage> {
  int milliseconds = 0;
  Timer? timer;

  // Start the timer
  void startTimer() {
    if (timer != null) return; // avoid multiple timers
    timer = Timer.periodic(const Duration(milliseconds: 10), (timer) {
      setState(() {
        milliseconds += 10;
      });
    });
  }

  // Stop the timer
  void stopTimer() {
    timer?.cancel();
    timer = null;
  }

  // Reset the timer
  void resetTimer() {
    stopTimer();
    setState(() {
      milliseconds = 0;
    });
  }

  // Format time as MM:SS:MS
  String formatTime(int milliseconds) {
    final minutes = (milliseconds ~/ 60000);
    final seconds = (milliseconds ~/ 1000) % 60;
    final millis = (milliseconds % 1000) ~/ 10; // 2 digits

    return '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}:'
        '${millis.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[200],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              formatTime(milliseconds), // ✅ use milliseconds here
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: startTimer, child: const Text("Start")),
                const SizedBox(width: 10),
                ElevatedButton(onPressed: stopTimer, child: const Text("Stop")),
                const SizedBox(width: 10),
                ElevatedButton(onPressed: resetTimer, child: const Text("Reset")),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
