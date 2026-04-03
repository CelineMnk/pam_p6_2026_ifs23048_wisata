import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pam_p6_2026_ifs23048_wisata/shared/widgets/top_app_bar_widget.dart';

void main() {
  testWidgets('TopAppBarWidget shows title', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          appBar: TopAppBarWidget(title: 'Wisata Review'),
        ),
      ),
    );

    expect(find.text('Wisata Review'), findsOneWidget);
  });
}