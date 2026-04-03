import 'package:flutter/material.dart';
import 'package:pam_p6_2026_ifs23048_wisata/data/dummy_data.dart';
import 'package:pam_p6_2026_ifs23048_wisata/shared/widgets/bottom_nav_widget.dart';
import 'package:pam_p6_2026_ifs23048_wisata/shared/widgets/top_app_bar_widget.dart';
import 'package:pam_p6_2026_ifs23048_wisata/features/wisata/wisata_detail_screen.dart';

class WisataScreen extends StatelessWidget {
  const WisataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TopAppBarWidget(
        title: 'Daftar Wisata',
      ),
      bottomNavigationBar: const BottomNavWidget(currentIndex: 1),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: dummyWisata.length,
        itemBuilder: (context, index) {
          final wisata = dummyWisata[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => WisataDetailScreen(wisata: wisata),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        wisata.image,
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 100,
                            height: 100,
                            color: Colors.grey.shade300,
                            child: const Icon(Icons.image_not_supported),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            wisata.name,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            wisata.location,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(Icons.star, size: 18, color: Colors.amber),
                              const SizedBox(width: 4),
                              Text(wisata.rating.toString()),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            wisata.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}