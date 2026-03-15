import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zenny/features/meditation/meditation_screen.dart';
import 'package:zenny/core/theme/app_theme.dart';
import 'package:zenny/core/models/meditation_track.dart';
import 'package:zenny/core/providers/app_providers.dart';

Widget _wrap(Widget w, {List<Override> overrides = const []}) =>
    ProviderScope(
      overrides: overrides,
      child: MaterialApp(theme: AppTheme.dark, home: w),
    );

final _fakeTracks = [
  const MeditationTrack(
    id: 't1',
    title: 'Ocean Breathing',
    type: 'breathing',
    emotion: 'stressed',
    audioUrl: '',
    musicUrl: '',
    imageUrl: '',
    duration: 300,
    lang: 'en',
  ),
  const MeditationTrack(
    id: 't2',
    title: 'Forest Rain',
    type: 'nature',
    emotion: 'tired',
    audioUrl: '',
    musicUrl: '',
    imageUrl: '',
    duration: 480,
    lang: 'en',
  ),
];

void main() {
  group('MeditationScreen', () {
    testWidgets('shows Meditate title', (t) async {
      await t.pumpWidget(_wrap(
        const MeditationScreen(),
        overrides: [
          meditationTracksProvider.overrideWith((_) async => _fakeTracks),
        ],
      ));
      await t.pump();
      expect(find.text('Meditate'), findsOneWidget);
    });

    testWidgets('shows category tabs', (t) async {
      await t.pumpWidget(_wrap(
        const MeditationScreen(),
        overrides: [
          meditationTracksProvider.overrideWith((_) async => _fakeTracks),
        ],
      ));
      await t.pump();
      expect(find.text('All'), findsOneWidget);
      expect(find.text('Breathing'), findsOneWidget);
      expect(find.text('Nature'), findsOneWidget);
    });

    testWidgets('shows For You label', (t) async {
      await t.pumpWidget(_wrap(
        const MeditationScreen(),
        overrides: [
          meditationTracksProvider.overrideWith((_) async => _fakeTracks),
        ],
      ));
      await t.pump();
      expect(find.text('For You'), findsOneWidget);
    });

    testWidgets('shows track titles after load', (t) async {
      await t.pumpWidget(_wrap(
        const MeditationScreen(),
        overrides: [
          meditationTracksProvider.overrideWith((_) async => _fakeTracks),
        ],
      ));
      await t.pump(); // trigger build
      await t.pumpAndSettle(); // wait for futures
      expect(find.text('Ocean Breathing'), findsWidgets);
    });
  });
}
