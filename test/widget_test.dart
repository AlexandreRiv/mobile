// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:pokecardex/app.dart';
import 'package:pokecardex/providers/cards_provider.dart';
import 'package:pokecardex/providers/sets_provider.dart';
import 'package:pokecardex/providers/theme_provider.dart';

void main() {
  testWidgets('App démarre sans erreur', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ThemeProvider()),
          ChangeNotifierProvider(create: (_) => SetsProvider()),
          ChangeNotifierProvider(create: (_) => CardsProvider()),
        ],
        child: const App(),
      ),
    );

    expect(find.text('PokéCardex'), findsOneWidget);
  });
}
