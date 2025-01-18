import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'charades_game.dart';

// Ensure the binding is initialized before setting orientations
void main() {
  WidgetsFlutterBinding.ensureInitialized(); // Initialize bindings
  SystemChrome.setPreferredOrientations([DeviceOrientation.landscapeLeft])
      .then((_) {
    runApp(CharadesGameApp());
  });
}
