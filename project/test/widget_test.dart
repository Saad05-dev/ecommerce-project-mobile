import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:project/main.dart';

void main() {
  testWidgets('Login navigates to Sign Up and shows success sheet',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());
    expect(find.text('Welcome Back'), findsOneWidget);

    final signUpLink = find.text('Sign Up');
    await tester.ensureVisible(signUpLink);
    await tester.tap(signUpLink);
    await tester.pumpAndSettle();
    expect(find.text('Create your account'), findsOneWidget);

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Adam Zagnoune');
    await tester.enterText(fields.at(1), 'adam@example.com');
    await tester.enterText(fields.at(2), '123456');

    final signUpBtn = find.widgetWithText(ElevatedButton, 'Sign Up');
    await tester.ensureVisible(signUpBtn);
    await tester.tap(signUpBtn);
    await tester.pumpAndSettle();

    expect(find.text('Successful!'), findsOneWidget);
    expect(find.text('Browse Home'), findsOneWidget);
  });
}
