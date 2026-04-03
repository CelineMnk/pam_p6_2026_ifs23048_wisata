import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pam_p6_2026_ifs23048_wisata/features/wisata/wisata_screen.dart';

void main() {
  testWidgets('WisataScreen shows title', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: WisataScreen(),
      ),
    );

    expect(find.text('Daftar Wisata'), findsOneWidget);
  });
}