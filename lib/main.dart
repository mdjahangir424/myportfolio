import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart' show BrowserContextMenu;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_core/firebase_core.dart';

import 'app/portfolio_app.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Page text is drawn on a canvas, so the browser's own right-click menu has
  // no "Copy" for it and hides Flutter's. Turn it off so SelectionArea's
  // Copy / Select all menu can show.
  if (kIsWeb) {
    await BrowserContextMenu.disableContextMenu();
  }

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final prefs = await SharedPreferences.getInstance();
  final isDarkMode = prefs.getBool('isDarkMode') ?? false;

  runApp(
    PortfolioApp(initialDarkMode: isDarkMode),
  );

  // Expose Flutter's semantics tree to assistive technologies on the web.
  if (kIsWeb) {
    SemanticsBinding.instance.ensureSemantics();
  }
}
