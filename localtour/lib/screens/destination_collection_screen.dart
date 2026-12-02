import 'package:flutter/material.dart';

import '../models/destination.dart';
import '../state/travel_store.dart';
import '../theme/app_theme.dart';
import '../widgets/copyright_footer.dart';
import '../widgets/destination_card.dart';
import 'destination_detail_screen.dart';

enum DestinationCollection { favorites, history }

class DestinationCollectionScreen extends StatelessWidget {
  const DestinationCollectionScreen({super.key, required this.collection});

  final DestinationCollection collection;

  String get _title => switch (collection) {
    DestinationCollection.favorites => 'Favorit saya',
    DestinationCollection.history => 'Riwayat perjalanan',
  };

  List<Destination> _destinations(TravelStore store) => switch (collection) {
    DestinationCollection.favorites => store.favorites,
    DestinationCollection.history => store.history,
  };

  @override
  Widget build(BuildContext context) {
    final store = TravelStore.instance;
    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        title: Text(_title),
        backgroundColor: cream,
        foregroundColor: ink,
        elevation: 0,
      ),
      body: AnimatedBuilder(
        animation: store,
        builder: (context, _) {
          final destinations = _destinations(store);
          if (destinations.isEmpty) {
            return _EmptyCollection(
              isHistory: collection == DestinationCollection.history,
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 20),
            itemCount: destinations.length,
            separatorBuilder: (_, _) => const SizedBox(height: 9),
            itemBuilder: (context, index) {
              final destination = destinations[index];
              return DestinationCard(
                destination: destination,
                isFavorite: store.isFavorite(destination),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) =>
                        DestinationDetailScreen(destination: destination),
                  ),
                ),
                onFavorite: () => store.toggleFavorite(destination),
              );
            },
          );
        },
      ),
      bottomNavigationBar: const SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: CopyrightFooter(),
        ),
      ),
    );
  }
}

class _EmptyCollection extends StatelessWidget {
  const _EmptyCollection({required this.isHistory});

  final bool isHistory;

  @override
  Widget build(BuildContext context) {
    final title = isHistory
        ? 'Belum ada riwayat'
        : 'Belum ada destinasi favorit';
    final subtitle = isHistory
        ? 'Destinasi yang kamu buka akan muncul di sini.'
        : 'Simpan tempat yang kamu suka agar mudah ditemukan lagi.';

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 68,
              height: 68,
              decoration: const BoxDecoration(
                color: Color(0xFFFFE9D7),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isHistory
                    ? Icons.history_rounded
                    : Icons.favorite_border_rounded,
                color: burntOrange,
                size: 31,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 6),
            Text(subtitle, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
