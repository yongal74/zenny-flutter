import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zenny/features/home/home_screen.dart';
import 'package:zenny/core/theme/app_theme.dart';

Widget _wrap(Widget w) => ProviderScope(child: MaterialApp(theme: AppTheme.dark, home: w));

void main() {
  group('HomeScreen', () {
    testWidgets('renders without error', (t) async {
      await t.pumpWidget(_wrap(const HomeScreen()));
      await t.pumpAndSettle();
      expect(find.byType(HomeScreen), findsOneWidget);
    });

    testWidgets('shows greeting', (t) async {
      await t.pumpWidget(_wrap(const HomeScreen()));
      await t.pumpAndSettle();
      expect(find.textContaining('Good morning'), findsOneWidget);
    });

    testWidgets('shows character name Hana', (t) async {
      await t.pumpWidget(_wrap(const HomeScreen()));
      await t.pumpAndSettle();
      expect(find.text('Hana'), findsOneWidget);
    });

    testWidgets('shows Quick Actions section', (t) async {
      await t.pumpWidget(_wrap(const HomeScreen()));
      await t.pumpAndSettle();
      expect(find.text('Quick Actions'), findsOneWidget);
    });

    testWidgets('shows Daily Quests section', (t) async {
      await t.pumpWidget(_wrap(const HomeScreen()));
      await t.pumpAndSettle();
      expect(find.text('Daily Quests'), findsOneWidget);
    });

    testWidgets('shows Hunger section with Feed button', (t) async {
      await t.pumpWidget(_wrap(const HomeScreen()));
      await t.pumpAndSettle();
      expect(find.text('Hunger'), findsOneWidget);
      expect(find.text('Feed'), findsOneWidget);
    });
  });
}
