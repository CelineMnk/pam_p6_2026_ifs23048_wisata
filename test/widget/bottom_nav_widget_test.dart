import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pam_p6_2026_ifs23048_wisata/shared/widgets/bottom_nav_widget.dart';

void main() {
  testWidgets('BottomNavWidget shows navigation labels', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          bottomNavigationBar: BottomNavWidget(currentIndex: 0),
        ),
      ),
    );

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Wisata'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}