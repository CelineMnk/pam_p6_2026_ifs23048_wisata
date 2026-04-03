import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pam_p6_2026_ifs23048_wisata/features/home/home_screen.dart';

void main() {
  testWidgets('HomeScreen shows main texts', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: HomeScreen(),
      ),
    );

    expect(find.text('Wisata Review'), findsOneWidget);
    expect(find.text('Temukan Tempat Wisata Terbaik'), findsOneWidget);
    expect(find.text('Rekomendasi Wisata'), findsOneWidget);
  });
}