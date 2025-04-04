/*
This test is meant to test the login access to email and password. 
There are issues arising from the private class the authentication is run through.
with co-pilot it has been attempted to amend these issues, with minimum changes to the Screen4 file.
The test still throws exception errors which are still unresolved after many attempts to change codes.
Most of this test code has now been altered by co-pilot assistance, 
with attempts to minimise changes to files containing the widgets to be tested.
*/



import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:matcher/matcher.dart' as matcher;
import 'package:deez_nuts_build_1/screen4.dart';
import 'package:deez_nuts_build_1/auth.dart';
import 'dart:async';
// import 'package:deez_nuts_build_1/main.dart';
// import 'package:deez_nuts_build_1/myuser.dart';

void main() {
  testWidgets('Test Firebase login', (WidgetTester tester) async {
    final mockFirebaseAuth = MockFirebaseAuth();
    //create mock authSercivce using MockFirebaseAuth
    final mockAuth = MockAuthServices(mockFirebaseAuth);

    //Build mock firebase auth and mock login info
    // final mockAuth = MockFirebaseAuth();
    final mockUserCredential = MockUserCredential();
    final mockUser = MockUser();

    //mock behaviour
    when(mockUserCredential.user).thenReturn(mockUser);
    when(mockUser.uid).thenReturn('usertest');
    when(mockFirebaseAuth.signInWithEmailAndPassword(
      email: 'test@test.com',
      password: 'test123',
    )).thenAnswer((_) async => mockUserCredential);

    

    await tester.pumpWidget(MaterialApp(home: Screen4()));
    // Use the setAuth method to update the private class state
    Screen4.setAuth(tester.element(find.byType(Screen4)), mockAuth);

    // final _Screen4State? debugState = Screen4.debugGetState(tester.element(find.byType(Screen4)));
    // expect(debugState?.auth, equals(mockAuth));

    // Dynamically retrieve the state and verify getAuthForTesting works as expected
    final dynamic state = tester.state(find.byType(Screen4));
    print('State retrieved: $state'); // Debugging check
    expect(state.getAuthForTesting(), matcher.equals(mockAuth));

    // Wait for all widgets to settle
    await tester.pumpAndSettle();

    //test email and password
    await tester.pumpAndSettle(); // Ensure full rendering
    await tester.tap(find.byKey(Key('loginButton')));

    //Verify sign-in method was called
    verify(mockFirebaseAuth.signInWithEmailAndPassword(
      email: 'test@test.com',
      password: 'test123',
    )).called(1);

//Check login successful
    expect(find.text('Login successful'), findsOneWidget);
  });
}

class MockAuthServices extends Mock implements AuthService {
  final MockFirebaseAuth firebaseAuth;

  MockAuthServices(this.firebaseAuth);

  @override
  Future<UserCredential> signInWithEmailAndPassword(
      String email,
      String password,
      ) async {
    //Delegate the call to MockFirebaseAuth
    return firebaseAuth.signInWithEmailAndPassword(
      email: 'test@test.com',
      password: 'test123',
    );
  }
}

class MockFirebaseAuth extends Mock implements FirebaseAuth {}

class MockUserCredential extends Mock implements UserCredential {
  @override
  final MockUser user = MockUser();
}

class MockUser extends Mock implements User {
  @override
  String get uid => 'usertest'; //Mock Uid
}
