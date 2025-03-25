import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:apoia_mais/flutter_flow/flutter_flow_icon_button.dart';
import 'package:apoia_mais/flutter_flow/flutter_flow_widgets.dart';
import 'package:apoia_mais/flutter_flow/flutter_flow_theme.dart';
import 'package:apoia_mais/index.dart';
import 'package:apoia_mais/main.dart';
import 'package:apoia_mais/flutter_flow/flutter_flow_util.dart';

import 'package:apoia_mais/auth/custom_auth/auth_util.dart';

void main() async {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await FlutterFlowTheme.initialize();
    await authManager.initialize();
  });

  setUp(() async {
    await authManager.signOut();
  });

  testWidgets('Display Upcoming Charity Events', (WidgetTester tester) async {
    _overrideOnError();

    await tester.pumpWidget(MyApp(
      entryPage: EventsWidget(),
    ));

    expect(find.byKey(const ValueKey('Column_jpz8')), findsWidgets);
    expect(find.text('Food Drive - Lisbon on April 10, 2025'), findsOneWidget);
    expect(
        find.text('Beach Cleanup - Porto on April 10, 2025'), findsOneWidget);
    expect(find.text('Blood Donation Camp - Cascais on April 20, 2025'),
        findsOneWidget);
  });

  testWidgets('Filter Events by Location', (WidgetTester tester) async {
    _overrideOnError();

    await tester.pumpWidget(MyApp(
      entryPage: EventsWidget(),
    ));

    await tester.enterText(find.byKey(const ValueKey('Button_4aud')), 'Porto');
    expect(find.text('Beach Cleanup - Porto'), findsOneWidget);
  });

  testWidgets('Display Charity List with Goals', (WidgetTester tester) async {
    _overrideOnError();

    await tester.pumpWidget(MyApp(
      entryPage: ExploreWidget(),
    ));

    expect(find.text('AMI'), findsOneWidget);
    expect(find.text('ReFood'), findsOneWidget);
    expect(find.text('SOS Animal'), findsOneWidget);
  });

  testWidgets('Filter Charities by Type or Name', (WidgetTester tester) async {
    _overrideOnError();

    await tester.pumpWidget(MyApp(
      entryPage: ExploreWidget(),
    ));

    await tester.enterText(find.byKey(const ValueKey('TextField_tmte')), 'AMI');
    expect(find.byKey(const ValueKey('Container_awln')), findsOneWidget);
    expect(find.text('AMI'), findsOneWidget);
  });

  testWidgets('Event Creation and Display', (WidgetTester tester) async {
    _overrideOnError();

    await tester.pumpWidget(const MyApp());
  });

  testWidgets('Charity Registration and Display', (WidgetTester tester) async {
    _overrideOnError();

    await tester.pumpWidget(const MyApp());
  });

  testWidgets('Badge Earned After Event Participation',
      (WidgetTester tester) async {
    _overrideOnError();

    await tester.pumpWidget(MyApp(
      entryPage: ProfileWidget(),
    ));

    expect(find.text('Community Contributor'), findsOneWidget);
  });
}

// There are certain types of errors that can happen during tests but
// should not break the test.
void _overrideOnError() {
  final originalOnError = FlutterError.onError!;
  FlutterError.onError = (errorDetails) {
    if (_shouldIgnoreError(errorDetails.toString())) {
      return;
    }
    originalOnError(errorDetails);
  };
}

bool _shouldIgnoreError(String error) {
  // It can fail to decode some SVGs - this should not break the test.
  if (error.contains('ImageCodecException')) {
    return true;
  }
  // Overflows happen all over the place,
  // but they should not break tests.
  if (error.contains('overflowed by')) {
    return true;
  }
  // Sometimes some images fail to load, it generally does not break the test.
  if (error.contains('No host specified in URI') ||
      error.contains('EXCEPTION CAUGHT BY IMAGE RESOURCE SERVICE')) {
    return true;
  }
  // These errors should be avoided, but they should not break the test.
  if (error.contains('setState() called after dispose()')) {
    return true;
  }

  return false;
}
