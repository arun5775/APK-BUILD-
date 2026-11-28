import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:tkg_futuristic_ai_mixed/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('End-to-end app tests', () {
    testWidgets('Full app launch and navigation', (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle();

      // Verify app loads
      expect(find.text('TKG Futuristic AI Mixed'), findsOneWidget);

      // Verify search view is present
      expect(find.byType(CustomSearchView), findsOneWidget);

      // Test search interaction
      await tester.enterText(find.byType(TextField), 'Flutter');
      await tester.pumpAndSettle();

      expect(find.text('Flutter'), findsOneWidget);
    });

    testWidgets('Checkbox animation flow', (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle();

      // Find checkbox
      final checkbox = find.byType(AnimatedCheckbox).first;
      expect(checkbox, findsOneWidget);

      // Tap to enable
      await tester.tap(checkbox);
      await tester.pumpAndSettle(const Duration(milliseconds: 200));

      // Tap to disable
      await tester.tap(checkbox);
      await tester.pumpAndSettle(const Duration(milliseconds: 200));
    });

    testWidgets('Radio animation flow', (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle();

      // Find radio
      final radio = find.byType(AnimatedRadio).first;
      expect(radio, findsOneWidget);

      // Tap to enable
      await tester.tap(radio);
      await tester.pumpAndSettle(const Duration(milliseconds: 400));

      // Tap to disable
      await tester.tap(radio);
      await tester.pumpAndSettle(const Duration(milliseconds: 400));
    });

    testWidgets('Search dialog flow', (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle();

      // Tap search icon in app bar
      await tester.tap(find.byIcon(Icons.search).first);
      await tester.pumpAndSettle();

      // Search delegate should open
      expect(find.byType(SearchDelegate), findsOneWidget);

      // Enter search query
      await tester.enterText(find.byType(TextField), 'Test query');
      await tester.pumpAndSettle();

      // Submit search
      await tester.tap(find.byIcon(Icons.search).last);
      await tester.pumpAndSettle();
    });

    testWidgets('Switch preference toggle', (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle();

      // Find switch in Dark Mode preference
      final switchFinder = find.byType(Switch).first;
      expect(switchFinder, findsOneWidget);

      // Toggle on
      await tester.tap(switchFinder);
      await tester.pumpAndSettle();

      // Toggle off
      await tester.tap(switchFinder);
      await tester.pumpAndSettle();
    });

    testWidgets('Navigation to settings sections', (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle();

      // Tap Account Settings
      await tester.tap(find.text('Account Settings'));
      await tester.pumpAndSettle();

      // Should show snackbar
      expect(find.byType(SnackBar), findsOneWidget);
    });

    testWidgets('Clear cache dialog', (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle();

      // Tap Clear Cache
      await tester.tap(find.text('Clear Cache'));
      await tester.pumpAndSettle();

      // Dialog should appear
      expect(find.text('Clear Cache'), findsOneWidget);
      expect(find.text('Cancel'), findsOneWidget);
      expect(find.text('Clear'), findsOneWidget);

      // Cancel
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
    });

    testWidgets('About dialog', (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle();

      // Tap About
      await tester.tap(find.text('About'));
      await tester.pumpAndSettle();

      // About dialog should appear
      expect(find.text('TKG Futuristic AI Mixed'), findsOneWidget);
      expect(find.text('Version 1.0.0'), findsOneWidget);

      // Close dialog
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
    });

    testWidgets('Theme switching', (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle();

      // Toggle dark mode switch
      final darkModeSwitch = find.byType(Switch).at(0);
      await tester.tap(darkModeSwitch);
      await tester.pumpAndSettle();

      // Toggle back
      await tester.tap(darkModeSwitch);
      await tester.pumpAndSettle();
    });

    testWidgets('Floating action button', (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle();

      // Tap FAB
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();
    });

    testWidgets('Scroll through settings', (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle();

      // Scroll down through all sections
      await tester.drag(find.byType(ListView), const Offset(0, -500));
      await tester.pumpAndSettle();

      await tester.drag(find.byType(ListView), const Offset(0, -500));
      await tester.pumpAndSettle();

      await tester.drag(find.byType(ListView), const Offset(0, -500));
      await tester.pumpAndSettle();

      // Scroll back up
      await tester.drag(find.byType(ListView), const Offset(0, 1000));
      await tester.pumpAndSettle();
    });
  });
}