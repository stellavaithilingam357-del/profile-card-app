import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:profile_card_app/main.dart';

void main() {
  testWidgets('Profile card displays all Stella Mary profile details', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ProfileCardApp());
    await tester.pumpAndSettle();

    expect(find.text('SM'), findsOneWidget);
    expect(find.text('V. Stella Mary'), findsOneWidget);
    expect(find.byIcon(Icons.verified_rounded), findsOneWidget);
    expect(find.text('AI&DS Student'), findsOneWidget);

    expect(find.text('Thamirabharani Engineering College'), findsOneWidget);
    expect(find.text('3rd Year / 5th Semester (3/5)'), findsOneWidget);
    expect(find.text('7.6'), findsOneWidget);
    expect(find.text('2028'), findsOneWidget);
    expect(find.text('C, C++, Python (Basics)'), findsOneWidget);
    expect(find.text('stellavaithilingam357@gmail.com'), findsOneWidget);

    expect(find.byIcon(Icons.favorite_rounded), findsOneWidget);
    expect(find.text('Keep Going... ♡'), findsOneWidget);

    expect(find.byTooltip('GitHub'), findsOneWidget);
    expect(find.byTooltip('LinkedIn'), findsOneWidget);
    expect(find.byTooltip('Email'), findsOneWidget);
  });

  testWidgets('Profile card adapts cleanly on compact mobile screens', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const ProfileCardApp());
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('V. Stella Mary'), findsOneWidget);

    await tester.ensureVisible(find.text('stellavaithilingam357@gmail.com'));
    await tester.tap(find.text('stellavaithilingam357@gmail.com'));
    await tester.pumpAndSettle();
    expect(find.text('Email copied to clipboard'), findsOneWidget);
  });
}
