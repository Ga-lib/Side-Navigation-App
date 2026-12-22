import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:side_navigation_app/main.dart';

void main() {
  testWidgets('editing the profile updates the profile page', (tester) async {
    tester.view.physicalSize = const Size(800, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MaterialApp(home: ProfilePage()));
    await tester.tap(find.text('Edit Profile'));
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextFormField, 'Name'), 'Jane Roe');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Jane Roe'), findsOneWidget);
  });
}
