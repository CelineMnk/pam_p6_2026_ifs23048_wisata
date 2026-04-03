import 'package:flutter/material.dart';

import '../../data/models/wisata_model.dart';

class WisataDetailScreen extends StatelessWidget {
  final WisataModel wisata;

  const WisataDetailScreen({
    super.key,
    required this.wisata,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(wisata.name),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              wisata.image,
              height: 230,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 230,
                  color: Colors.grey.shade300,
                  child: const Icon(Icons.image_not_supported, size: 48),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Text(
            wisata.name,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 6),
          Text(
            wisata.location,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.star, color: Colors.amber),
              const SizedBox(width: 6),
              Text(
                wisata.rating.toString(),
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(wisata.category),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'Deskripsi',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            wisata.description,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 20),
          Text(
            'Review',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            wisata.review,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 20),
          Text(
            'Informasi Tambahan',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Hari Buka: ${wisata.openDays}'),
                  const SizedBox(height: 6),
                  Text('Jam Operasional: ${wisata.openTime}'),
                  const SizedBox(height: 6),
                  Text('Harga Tiket: Rp${wisata.ticketPrice}'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}