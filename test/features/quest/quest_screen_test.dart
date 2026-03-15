import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zenny/features/quest/quest_screen.dart';
import 'package:zenny/features/shop/shop_screen.dart';
import 'package:zenny/core/theme/app_theme.dart';

Widget _wrap(Widget w) => ProviderScope(child: MaterialApp(theme: AppTheme.dark, home: w));

void main() {
  group('QuestScreen', () {
    testWidgets('renders Quests title', (t) async {
      await t.pumpWidget(_wrap(const QuestScreen()));
      await t.pumpAndSettle();
      expect(find.text('Quests'), findsOneWidget);
    });

    testWidgets('shows Daily Quests section', (t) async {
      await t.pumpWidget(_wrap(const QuestScreen()));
      await t.pumpAndSettle();
      expect(find.text('Daily Quests'), findsOneWidget);
    });

    testWidgets('shows Weekly Challenges section', (t) async {
      await t.pumpWidget(_wrap(const QuestScreen()));
      await t.pumpAndSettle();
      expect(find.text('Weekly Challenges'), findsOneWidget);
    });

    testWidgets('shows Daily Progress bar', (t) async {
      await t.pumpWidget(_wrap(const QuestScreen()));
      await t.pumpAndSettle();
      expect(find.text('Daily Progress'), findsOneWidget);
    });
  });

  group('ShopScreen', () {
    testWidgets('renders Shop title', (t) async {
      await t.pumpWidget(_wrap(const ShopScreen()));
      await t.pumpAndSettle();
      expect(find.text('Shop'), findsOneWidget);
    });

    testWidgets('shows LIMITED TIME banner', (t) async {
      await t.pumpWidget(_wrap(const ShopScreen()));
      await t.pumpAndSettle();
      expect(find.text('LIMITED TIME'), findsOneWidget);
    });

    testWidgets('shows category All tab', (t) async {
      await t.pumpWidget(_wrap(const ShopScreen()));
      await t.pumpAndSettle();
      expect(find.text('All'), findsOneWidget);
    });
  });
}
