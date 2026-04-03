import 'package:flutter_test/flutter_test.dart';
import 'package:pam_p6_2026_ifs23048_wisata/data/dummy_data.dart';

void main() {
  group('Dummy Data Test', () {
    test('dummyWisata should not be empty', () {
      expect(dummyWisata.isNotEmpty, true);
    });

    test('dummyWisata should contain at least 10 items', () {
      expect(dummyWisata.length >= 10, true);
    });

    test('first item should have valid data', () {
      final first = dummyWisata.first;

      expect(first.name.isNotEmpty, true);
      expect(first.location.isNotEmpty, true);
      expect(first.image.isNotEmpty, true);
      expect(first.description.isNotEmpty, true);
      expect(first.review.isNotEmpty, true);
      expect(first.rating > 0, true);
    });
  });
}