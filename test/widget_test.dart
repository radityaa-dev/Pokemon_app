import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pokemon_app/main.dart';

void main() {
  testWidgets('selecting a Pokemon opens its enlarged detail', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const PokemonApp());

    expect(find.text('Temukan Pokémon'), findsOneWidget);
    expect(find.text('Bulbasaur'), findsOneWidget);

    await tester.tap(find.text('Bulbasaur'));
    await tester.pumpAndSettle();

    final detailPage = find.byType(PokemonDetailPage);
    expect(
      find.descendant(of: detailPage, matching: find.text('#001')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: detailPage, matching: find.text('Grass · Poison')),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: detailPage,
        matching: find.text('Ketuk gambar dan nikmati detail Pokémon ini.'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('search filters the Pokemon list', (WidgetTester tester) async {
    await tester.pumpWidget(const PokemonApp());

    await tester.enterText(find.byType(EditableText), 'Pikachu');
    await tester.pump();

    expect(find.text('1 ditemukan'), findsOneWidget);
    expect(find.text('Pikachu', skipOffstage: true), findsWidgets);
    expect(find.text('Bulbasaur'), findsNothing);
  });
}
