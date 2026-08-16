import 'package:bridge/theme/colors.dart';
import 'package:bridge/theme/theme.dart';
import 'package:bridge/widgets/bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppTheme', () {
    test('light theme uses brand teal as primary', () {
      final theme = AppTheme.light;
      expect(theme.colorScheme.primary, AppColors.teal);
      expect(theme.useMaterial3, isTrue);
    });

    test('scaffold background is brand sand', () {
      expect(AppTheme.light.scaffoldBackgroundColor, AppColors.sand);
    });
  });

  group('BridgeBottomNavBar', () {
    testWidgets('renders all 5 tabs and highlights the selected one', (
      tester,
    ) async {
      var selectedIndex = 0;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: StatefulBuilder(
            builder: (context, setState) {
              return Scaffold(
                bottomNavigationBar: BridgeBottomNavBar(
                  currentIndex: selectedIndex,
                  onTap: (index) => setState(() => selectedIndex = index),
                ),
              );
            },
          ),
        ),
      );

      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Sessions'), findsOneWidget);
      expect(find.text('Reflection'), findsOneWidget);
      expect(find.text('Library'), findsOneWidget);
      expect(find.text('Profile'), findsOneWidget);

      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();

      expect(selectedIndex, 4);
    });
  });
}
