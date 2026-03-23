import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'providers/cards_provider.dart';
import 'providers/sets_provider.dart';
import 'providers/theme_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => SetsProvider()),
        ChangeNotifierProvider(create: (_) => CardsProvider()),
      ],
      child: const App(),
    ),
  );
}
