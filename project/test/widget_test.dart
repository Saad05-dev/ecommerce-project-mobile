import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project/main.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });
  testWidgets('Auth screens navigation, forgot password, and success sheet',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());
    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Continue with Google'), findsOneWidget);
    expect(find.text('Apple'), findsNothing);

    // Forgot Password opens cleanly
    final forgotLink = find.text('Forgot Password?');
    await tester.ensureVisible(forgotLink);
    await tester.tap(forgotLink);
    await tester.pumpAndSettle();
    expect(find.text('Send Reset Link'), findsOneWidget);
    await tester.tap(find.text('Back to Sign In'));
    await tester.pumpAndSettle();

    // Sign Up flow shows animated success sheet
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
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();

    expect(find.text('Successful!'), findsOneWidget);
    expect(find.text('Browse Home'), findsOneWidget);
  });
}
