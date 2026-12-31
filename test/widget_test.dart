import 'package:fitmate/app/app.dart';
import 'package:fitmate/features/home/presentation/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('FitMate opens the Material 3 home page with an empty schedule', (
    tester,
  ) async {
    await tester.pumpWidget(const FitMateApp());

    expect(
      Theme.of(tester.element(find.byType(HomePage))).useMaterial3,
      isTrue,
    );
    expect(find.text('FitMate'), findsOneWidget);
    expect(find.text('Bạn chưa có buổi tập nào hôm nay.'), findsOneWidget);
    expect(find.text('Tiến trình tập luyện'), findsOneWidget);
  });

  testWidgets('Home scrolls on a small screen with large text', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 480));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      const MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(2)),
          child: HomePage(),
        ),
      ),
    );

    final progress = find.text('Tiến trình tập luyện');
    await tester.ensureVisible(progress);
    await tester.pumpAndSettle();
    expect(progress.hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
