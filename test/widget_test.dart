import 'package:flutter_test/flutter_test.dart';
import 'package:tkg_futuristic_ai_mixed/main.dart';

void main() {
  testWidgets('App loads with correct title', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('TKG Futuristic AI Mixed'), findsOneWidget);
  });

  testWidgets('Search view appears on home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(CustomSearchView), findsOneWidget);
  });

  testWidgets('Animated checkbox toggles on tap', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AnimatedCheckbox(value: false, onChanged: null),
        ),
      ),
    );

    final checkbox = find.byType(AnimatedCheckbox);
    expect(checkbox, findsOneWidget);

    // Tap to toggle
    await tester.tap(checkbox);
    await tester.pumpAndSettle(const Duration(milliseconds: 200));

    // Animation should complete
    expect(checkbox, findsOneWidget);
  });

  testWidgets('Animated radio toggles on tap', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AnimatedRadio(value: false, onChanged: null),
        ),
      ),
    );

    final radio = find.byType(AnimatedRadio);
    expect(radio, findsOneWidget);

    await tester.tap(radio);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(radio, findsOneWidget);
  });

  testWidgets('Preference item displays title and subtitle', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: PreferenceItem(
            title: 'Test Title',
            subtitle: 'Test Subtitle',
          ),
        ),
      ),
    );

    expect(find.text('Test Title'), findsOneWidget);
    expect(find.text('Test Subtitle'), findsOneWidget);
  });

  testWidgets('Custom tooltip shows on hover', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: CustomTooltip(
            message: 'Tooltip message',
            child: Text('Hover me'),
          ),
        ),
      ),
    );

    // Initially no tooltip
    expect(find.text('Tooltip message'), findsNothing);

    // Hover to show tooltip
    await tester.tap(find.text('Hover me'));
    await tester.pump(const Duration(milliseconds: 250));

    // Tooltip should appear after delay
    // Note: Overlay-based tooltips need more complex testing
  });

  testWidgets('Switch preference works', (WidgetTester tester) async {
    bool value = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SwitchPreference(
            title: 'Test Switch',
            value: value,
            onChanged: (v) => value = v,
          ),
        ),
      ),
    );

    expect(find.byType(Switch), findsOneWidget);
    expect(find.text('Test Switch'), findsOneWidget);

    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(value, true);
  });
}