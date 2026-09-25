import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const PomodoroApp());
}

class PomodoroApp extends StatelessWidget {
  const PomodoroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pomodoro Timer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark, // Interface escura fica mais elegante no desktop
        ),
        useMaterial3: true,
      ),
      home: const PomodoroScreen(),
    );
  }
}

class PomodoroScreen extends StatefulWidget {
  const PomodoroScreen({super.key});

  @override
  State<PomodoroScreen> createState() => _PomodoroScreenState();
}

class _PomodoroScreenState extends State<PomodoroScreen> {
  static const int workDuration = 25 * 60; // 25 minutos em segundos
  static const int breakDuration = 5 * 60; // 5 minutos em segundos

  int _timeLeft = workDuration;
  bool _isRunning = false;
  bool _isWorkSession = true;
  Timer? _timer;

  void _startTimer() {
    if (_isRunning) return;

    setState(() {
      _isRunning = true;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_timeLeft > 0) {
          _timeLeft--;
        } else {
          _timer?.cancel();
          _isRunning = false;
          // Alterna automaticamente entre Foco e Pausa quando o tempo acaba
          _toggleSession(); 
        }
      });
    });
  }

  void _pauseTimer() {
    _timer?.cancel();
    setState(() {
      _isRunning = false;
    });
  }

  void _resetTimer() {
    _timer?.cancel();
    setState(() {
      _isRunning = false;
      _timeLeft = _isWorkSession ? workDuration : breakDuration;
    });
  }

  void _toggleSession() {
    setState(() {
      _isWorkSession = !_isWorkSession;
      _timeLeft = _isWorkSession ? workDuration : breakDuration;
      _isRunning = false;
    });
  }

  String _formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _isWorkSession ? 'Tempo de Foco' : 'Pausa Curta',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              _formatTime(_timeLeft),
              style: const TextStyle(
                fontSize: 100,
                fontWeight: FontWeight.bold,
                fontFeatures: [FontFeature.tabularFigures()], // Mantém os números alinhados
              ),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton.large(
                  onPressed: _isRunning ? _pauseTimer : _startTimer,
                  child: Icon(_isRunning ? Icons.pause : Icons.play_arrow),
                ),
                const SizedBox(width: 20),
                FloatingActionButton(
                  onPressed: _resetTimer,
                  backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
                  child: const Icon(Icons.refresh),
                ),
              ],
            ),
            const SizedBox(height: 40),
            TextButton.icon(
              onPressed: _toggleSession,
              icon: const Icon(Icons.swap_horiz),
              label: Text(_isWorkSession ? 'Pular para Pausa' : 'Voltar para Foco'),
            )
          ],
        ),
      ),
    );
  }
}
