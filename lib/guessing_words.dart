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
  bool _hasWon = false; // New state to track if the player has won
  List<String> _remainingWords = [];
  String? _currentWord;

  @override
  void initState() {
    super.initState();

    // Initialize _remainingWords with the words from the category
    _remainingWords = List.from(widget.category.words);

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

    var messageToShow = "Get Ready!";
    var messageColor = Colors.white;

    if (_hasWon) {
      messageToShow = "You Win!";
      messageColor = Colors.green;
    } else if (_hasTimerStopped) {
      messageToShow = "Time Up!";
      messageColor = Colors.red;
    } else if (_hasPassed) {
      messageToShow = "Pass it";
      messageColor = Colors.yellow;
    } else if (_isCorrect) {
      messageToShow = "Correct!";
      messageColor = Colors.lightGreen;
    } else {
      messageToShow = _currentWord ?? _selectRandomWord(context);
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
              _hasTimerStopped || _hasWon ? elevatedButton : timerWidget,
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
    setState(() {
      _remainingWords = List.from(widget.category.words); // Reset the remaining words
      _hasTimerStopped = false; // Reset timer state
      _hasPassed = false; // Reset pass state
      _isCorrect = false; // Reset correct state
      _hasWon = false; // Reset win state
      _currentWord = null; // Clear current word
    });
  }

  String _selectRandomWord(BuildContext context) {
    if (_remainingWords.isEmpty) {
      // Set the win state if no words remain
      setState(() {
        _hasWon = true;
      });
      return "You Win!";
    }

    if (_currentWord == null) {
      final randomGenerator = Random();
      int randomIndex = randomGenerator.nextInt(_remainingWords.length);
      _currentWord = _remainingWords[randomIndex];
    }

    return _currentWord!;
  }

  void _processGesture(DragEndDetails details) {
    if (_hasTimerStopped || _hasWon) return;

    setState(() {
      if (details.primaryVelocity != null && details.primaryVelocity! > 0) {
        // Correct gesture
        _isCorrect = true;
        _hasPassed = false;
      } else {
        // Pass gesture
        _isCorrect = false;
        _hasPassed = true;
      }

      // Remove the current word from the list
      if (_currentWord != null) {
        _remainingWords.remove(_currentWord);
        _currentWord = null; // Reset current word to select a new one
      }
    });
  }

  void _showANewWord() {
    if (_hasTimerStopped || _hasWon) return;

    setState(() {
      _isCorrect = false;
      _hasPassed = false;

      // Select a new word
      _currentWord = null;
    });
  }
}
