import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:sensors/sensors.dart';

import 'countdown_timer.dart';
import 'game_data.dart';

class GuessingWordsWidget extends StatefulWidget {
  final Category category;
  final int startTime;

  const GuessingWordsWidget({
    Key? key,
    required this.category,
    required this.startTime,
  }) : super(key: key);

  @override
  State<GuessingWordsWidget> createState() => _GuessingWordsState();
}

class _GuessingWordsState extends State<GuessingWordsWidget> {
  bool _hasTimerStopped = false;
  bool _hasPassed = false;
  bool _isCorrect = false;

  @override
  void initState() {
    super.initState();

    gyroscopeEvents.listen((GyroscopeEvent event) {
      if (event.y < -5 && event.x < 0 && event.z < 0) {
        setState(() {
          _isCorrect = true;
          _hasPassed = false;
        });
      }

      if (event.y > 5 && event.x > 0 && event.z > 0.5) {
        setState(() {
          _isCorrect = false;
          _hasPassed = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final timerWidget = CountDownTimer(
      secondsRemaining: widget.startTime,
      whenTimeExpires: () {
        setState(() {
          _hasTimerStopped = true;
        });
      },
      countDownTimerStyle: const TextStyle(
        color: Colors.white,
        backgroundColor: Colors.blue,
        fontSize: 54.0,
      ),
    );

    final elevatedButton = ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.all(8.0),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      onPressed: () => _playAgain(context),
      child: const Text(
        "Play Again",
        style: TextStyle(color: Colors.white, fontSize: 54.0),
      ),
    );

    final dynamicWidget = _hasTimerStopped ? elevatedButton : timerWidget;

    var messageToShow = _hasTimerStopped
        ? "Time Up!!"
        : _selectRandomWord(widget.category.words);

    var messageColor = _hasTimerStopped ? Colors.red : Colors.white;

    if (_hasPassed) {
      messageToShow = "Pass it";
      messageColor = Colors.yellow;
    }

    if (_isCorrect) {
      messageToShow = "Correct!!";
      messageColor = Colors.lightGreen;
    }

    final messageWidget = Text(
      messageToShow,
      style: TextStyle(color: messageColor, fontSize: 54.0),
    );

    return GestureDetector(
      onDoubleTap: _showANewWord,
      onHorizontalDragEnd: (details) => _goBack(context, details),
      onVerticalDragEnd: _processGesture,
      child: Container(
        height: 150,
        width: 850,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              dynamicWidget,
              Container(
                height: 150,
                width: 850,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5.0),
                  color: Colors.blue,
                ),
                child: Center(child: messageWidget),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _goBack(BuildContext context, DragEndDetails details) {
    if (details.primaryVelocity != null && details.primaryVelocity! > 0) {
      Navigator.pop(context);
    }
  }

  void _playAgain(BuildContext context) {
    Navigator.pop(context);
  }

  String _selectRandomWord(List<String> words) {
    final randomGenerator = Random();
    return words[randomGenerator.nextInt(words.length)];
  }

  void _processGesture(DragEndDetails details) {
    if (_hasTimerStopped) return;

    if (details.primaryVelocity != null && details.primaryVelocity! > 0) {
      setState(() {
        _isCorrect = true;
        _hasPassed = false;
      });
    } else {
      setState(() {
        _isCorrect = false;
        _hasPassed = true;
      });
    }
  }

  void _showANewWord() {
    if (_hasTimerStopped) return;

    setState(() {
      _isCorrect = false;
      _hasPassed = false;
    });
  }
}
