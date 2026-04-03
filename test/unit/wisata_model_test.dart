import 'package:flutter_test/flutter_test.dart';
import 'package:pam_p6_2026_ifs23048_wisata/data/models/wisata_model.dart';

void main() {
  group('WisataModel Test', () {
    test('should create WisataModel correctly', () {
      const wisata = WisataModel(
        id: 1,
        name: 'Danau Toba',
        location: 'Sumatera Utara',
        image: 'assets/images/danau_toba.jpg',
        description: 'Danau vulkanik terbesar di Indonesia.',
        rating: 4.8,
        review: 'Sangat indah dan cocok untuk liburan.',
        category: 'Alam',
        openDays: 'Setiap Hari',
        openTime: '08.00 - 18.00',
        ticketPrice: 10000,
      );

      expect(wisata.id, 1);
      expect(wisata.name, 'Danau Toba');
      expect(wisata.location, 'Sumatera Utara');
      expect(wisata.rating, 4.8);
      expect(wisata.ticketPrice, 10000);
    });
  });
}