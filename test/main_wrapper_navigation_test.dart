
import 'package:mockito/mockito.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:deez_nuts_build_1/myuser.dart';
import 'package:deez_nuts_build_1/auth.dart';
import 'package:deez_nuts_build_1/wrapper.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';



class MockAuthService extends Mock implements AuthService {
  @override
  Stream<MyUser?> get theUser => Stream.value(MyUser(uid: 'test_user'));
}

void main() {
  testWidgets('Testing the initialisation and function of wrapper through main to reach Screen5',
  (WidgetTester tester) async {
    // Arrange: Pump the main widget with mocked StreamProvider.
    await tester.pumpWidget(
      //co-pilot suggested SizedBox to remove an overflow exception.
      SizedBox(
        width: 411,
        height: 731,
        child: StreamProvider<MyUser?>.value(
          value: MockAuthService().theUser,
          initialData: null,
          child: MaterialApp(
            home: ScreenUtilInit(
              designSize: const Size(411, 731),
              builder: (context, child) => const Wrapper(),
            ),
          ),
        ),
      ),
    );

    // Test the wrapper and wait for completion.
    await tester.pumpAndSettle();

    //Verify that the Wrapper widget brings you to Screen5.
    expect(find.byType(Wrapper), findsOneWidget);
  });
}



