import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:pbl_if14/data/repository.dart';
import 'package:pbl_if14/main.dart';

Repository offline() =>
    Repository(client: MockClient((_) async => http.Response('down', 503)));

/// 360dp wide phone with enlarged system text: overflows fail the test.
void useSmallPhone(WidgetTester tester) {
  tester.view.physicalSize = const Size(360, 640);
  tester.view.devicePixelRatio = 1;
  tester.platformDispatcher.textScaleFactorTestValue = 1.3;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearAllTestValues);
}

void main() {
  test('parses API rows', () async {
    final repository = Repository(
      client: MockClient(
        (_) async => http.Response(
          '[{"id_destination":"7","destination_name":"Pier",'
          '"latitude":"1.1","longitude":"104","destination_image_1":"%%"}]',
          200,
        ),
      ),
    );
    final result = await repository.iconicPlaces();
    expect(result.isSample, isFalse);
    expect(result.items.single.name, 'Pier');
    expect(result.items.single.hasLocation, isTrue);
    expect(result.items.single.cover, isNull);
  });

  testWidgets('falls back to sample data and opens a destination', (
    tester,
  ) async {
    useSmallPhone(tester);
    await tester.pumpWidget(MyApp(repository: offline()));
    await tester.pumpAndSettle();
    expect(
      find.text('Server unavailable. Showing sample data.'),
      findsOneWidget,
    );

    final card = find.text('Welcome to Batam Sign');
    await tester.scrollUntilVisible(
      card,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(card);
    await tester.pumpAndSettle();
    await tester.tap(card);
    await tester.pumpAndSettle();
    expect(find.text('About this place'), findsOneWidget);
  });

  testWidgets('browses a category and the About tab', (tester) async {
    useSmallPhone(tester);
    await tester.pumpWidget(MyApp(repository: offline()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Landmarks'));
    await tester.pumpAndSettle();
    expect(find.text('Barelang Bridge'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();
    expect(find.text('Januar Rio Grace Sitorus'), findsOneWidget);
  });
}
