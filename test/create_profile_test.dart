import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:deez_nuts_build_1/screen3.dart';

void main() {
  testWidgets('CreateProfile builds properly', (WidgetTester tester) async {
    // Arrange: Create necessary controllers
    final formKey = GlobalKey<FormState>();
    final emailController = TextEditingController();
    final usernameController = TextEditingController();
    final passwordController = TextEditingController();

    //Verify the CreatePrrofile widget builds properly.
    await tester.pumpWidget(
      ScreenUtilInit( //needed to correct an exception  caused by use of util funtions in widget.
        designSize: const Size(375, 812),
        builder: (context, child) => MaterialApp(
          home: Scaffold( //needed to wrap text field.
            body: CreateProfile(
              formKey: formKey,
              emailController: emailController,
              usernameController: usernameController,
              passwordController: passwordController,
              signUp: () async => null, // Mock sign-up function.
            ),
          ),
        ),
      ),
    );

    // Verify email, username and password widgets.
    expect(find.text("Email"), findsOneWidget);
    expect(find.text("Username"), findsOneWidget);
    expect(find.text("Password"), findsOneWidget);
  });
}
