import 'package:flutter_test/flutter_test.dart';
import 'package:pam_p6_2026_ifs23048_wisata/app.dart';

void main() {
  testWidgets('App should start and show home screen', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Wisata Review'), findsWidgets);
  });
}