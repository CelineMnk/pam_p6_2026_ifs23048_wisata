import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pam_p6_2026_ifs23048_wisata/features/profile/profile_screen.dart';

void main() {
  testWidgets('ProfileScreen shows title and app info', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: ProfileScreen(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Profile'), findsWidgets);
    expect(find.text('Informasi Aplikasi'), findsOneWidget);
    expect(find.text('Nama Aplikasi: Wisata Review'), findsOneWidget);
    expect(find.text('Topik: Review Tempat Wisata'), findsOneWidget);
  });
}