import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:deez_nuts_build_1/screen3.dart';

void main() {
  testWidgets('EnterForfeits validates input correctly',
      (WidgetTester tester) async {
    // Arrange: Mock validation function
    bool isValid = false;
    void mockValidation(bool valid, String f1, String f2, String f3) {
      isValid = valid;
    }

    await tester.pumpWidget(
      ScreenUtilInit(//needed to correct the exception cause by screenutil.
        designSize: const Size(375, 812),
        builder: (context, child) => MaterialApp(
          home: Scaffold( //needed to wrap text field.
            body: EnterForfeits(forfeitValidation: mockValidation),
          ),
        ),
      ),
    );

    // Verify forfeits entere values.
    await tester.enterText(find.byType(TextField).at(0), "Jump in a pool");
    await tester.enterText(find.byType(TextField).at(1), "Sing in public");
    await tester.enterText(find.byType(TextField).at(2), "Dance in a mall");

    // Trigger validation
    await tester.pump();

    // Verify validation passed.
    expect(isValid, true);
  });
}
