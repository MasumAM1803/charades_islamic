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
  int _readyCountdown = 3;
  bool _isGameStarted = false;
  bool _hasTimerStopped = false;
  bool _hasPassed = false;
  bool _isCorrect = false;
  bool _hasWon = false;
  bool _isChange = false;
  List<String> _remainingWords = [];
  String? _currentWord;
  Timer? _wordChangeTimer;
  int _totalCorrect = 0;

  @override
  void initState() {
    super.initState();

    // Initialize _remainingWords with the words from the category
    _remainingWords = List.from(widget.category.words);

    // Start a countdown before the game starts
    Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_readyCountdown > 1) {
        setState(() {
          _readyCountdown--;
        });
      } else {
        timer.cancel();
        setState(() {
          _isGameStarted = true;
          _currentWord = _selectRandomWord(context);
        });
      }
    });

    gyroscopeEvents.listen((GyroscopeEvent event) {
      if (event.y < -7 && event.x < 0 && event.z < 0) {
        _handleCorrectGesture();
      } else if (event.y > 7 && event.x > 0 && event.z > 0.5) {
        _handlePassGesture();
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
        decoration: TextDecoration.none
      ),
    );

    final elevatedButton = ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.all(8.0),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        side: BorderSide(
          width: 3.0,
          color: Colors.grey,
        ),
      ),
      onPressed: () => _playAgain(context),
      child: const Text(
        "Play Again",
        style: TextStyle(color: Colors.white, fontSize: 54.0, decoration: TextDecoration.none),
      ),
    );

    var messageToShowStarted = "Get Ready!";
    var messageColorStarted = Colors.amber;
    var countdownToShowStarted = "$_readyCountdown";
    var messageToShow = "Loading...";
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

    final messageStartedWidget = Text(
      messageToShowStarted,
      style: TextStyle(color: messageColorStarted, fontSize: 58.0, fontWeight: FontWeight.w900, decoration: TextDecoration.none),
    );

    final countdownStartedWidget = Text(
      countdownToShowStarted,
      style: TextStyle(color: Colors.white, fontSize: 64.0, fontWeight: FontWeight.w900, decoration: TextDecoration.none),
    );

    final messageWidget = Text(
      messageToShow,
      style: TextStyle(color: messageColor, fontSize: 54.0, decoration: TextDecoration.none),
    );

    final messageTotalWidget = (_hasTimerStopped || _hasWon)
      ? Text("Kamu berhasil menebak $_totalCorrect kata",
        style: const TextStyle(color: Colors.white, fontSize: 20.0, decoration: TextDecoration.none),
    )
      : const SizedBox.shrink();

    return !_isGameStarted ? // Countdown first, then game
    Container(
      height: double.infinity, // Makes the container fill the available height
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5.0),
        color: Colors.blue,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: messageStartedWidget),
          SizedBox(height: 12),
          Center(child: countdownStartedWidget),
        ],
      ),
    )
    : GestureDetector(
      onDoubleTap: _showANewWord,
      onHorizontalDragEnd: (details) => _goBack(context, details),
      onVerticalDragEnd: _processGesture,
      child: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5.0),
          color: Colors.blue,
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _hasTimerStopped || _hasWon ? elevatedButton : timerWidget,
              Container(
                height: 240,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5.0),
                  color: Colors.blue,
                ),
                child: Stack( // Wrap with Stack for precise positioning
                  children: [
                    Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Center(child: messageWidget),
                          SizedBox(height: 20),
                          Center(child: messageTotalWidget),
                        ],
                      ),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: Padding(
                          padding: EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 6), // Adjust padding as needed
                          child: GestureDetector(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: Text(
                              "Kembali",
                              style: TextStyle(
                                fontSize: 22,
                                color: Colors.white,
                                decoration: TextDecoration.none,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                  ),
                )
        ])
        ),
      )
    );
  }

  void _goBack(BuildContext context, DragEndDetails details) {
    if (details.primaryVelocity != null && details.primaryVelocity! > 0) {
      Navigator.pop(context);
    }
  }

  void _playAgain(BuildContext context) {
    setState(() {
      _remainingWords = List.from(widget.category.words);
      _hasTimerStopped = false;
      _hasPassed = false;
      _isCorrect = false;
      _isChange = false;
      _hasWon = false;
      _currentWord = null;
      _totalCorrect = 0;

      // Restart the countdown
      Timer.periodic(const Duration(seconds: 1), (timer) {
        if (_readyCountdown > 1) {
          setState(() {
            _readyCountdown--;
          });
        } else {
          timer.cancel();
          setState(() {
            _isGameStarted = true;
            _currentWord = _selectRandomWord(context);
          });
        }
      });
    });
  }

  String _selectRandomWord(BuildContext context) {
    if (_remainingWords.isEmpty) {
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
    if (details.primaryVelocity != null && details.primaryVelocity! > 0) {
      _handleCorrectGesture();
    } else {
      _handlePassGesture();
    }
  }

  void _handleCorrectGesture() {
    setState(() {
      _isCorrect = true;
      _hasPassed = false;
      _isChange = true;
      _totalCorrect += 1;
      _removeCurrentWord();
      _startWordChangeTimer();
    });
  }

  void _handlePassGesture() {
    setState(() {
      _isCorrect = false;
      _hasPassed = true;
      _isChange = true;
      _removeCurrentWord();
      _startWordChangeTimer();
    });
  }

  void _removeCurrentWord() {
    if (_currentWord != null) {
      _remainingWords.remove(_currentWord);
      _currentWord = null;

      if (_remainingWords.isEmpty) {
        _hasWon = true;
      }
    }
  }

  @override
  void dispose() {
    _wordChangeTimer?.cancel();
    super.dispose();
  }

  void _startWordChangeTimer() {
    _wordChangeTimer?.cancel();
    _wordChangeTimer = Timer.periodic(const Duration(milliseconds: 500), (timer) {
      if (!_hasTimerStopped && !_hasWon && _isChange) {
        _showANewWord();
        _isChange = false;
      } else {
        timer.cancel();
      }
    });
  }

  void _showANewWord() {
    setState(() {
      _isCorrect = false;
      _hasPassed = false;
      _removeCurrentWord();
    });
  }
}
