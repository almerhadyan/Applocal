import 'package:flutter/material.dart';
import '../models/destination.dart';
import '../services/weather_service.dart';
import '../theme.dart';

class DetailScreen extends StatefulWidget {
  final Destination destination; // data dikirim dari kartu yang diketuk
  const DetailScreen({super.key, required this.destination});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late Future<Weather> _weather;

  @override
  void initState() {
    super.initState();
    _weather = WeatherService.fetch(widget.destination.lat, widget.destination.lng);
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.destination;
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: AppColors.orange,
            automaticallyImplyLeading: false,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: CircleAvatar(
                backgroundColor: Colors.white,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: AppColors.deepBrown),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: 'dest_${d.id}',
                child: Image.asset(d.image, fit: BoxFit.cover),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(d.name, style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.location_on,
                          size: 18, color: AppColors.orange),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(d.location,
                            style: const TextStyle(color: Colors.black54)),
                      ),
                      const Icon(Icons.star, size: 20, color: AppColors.gold),
                      const SizedBox(width: 4),
                      Text(d.rating.toStringAsFixed(1),
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _WeatherBox(future: _weather),
                  const SizedBox(height: 20),
                  Text('Deskripsi', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text(d.description,
                      style: const TextStyle(height: 1.5, fontSize: 15)),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      const Icon(Icons.access_time,
                          size: 20, color: AppColors.orange),
                      const SizedBox(width: 8),
                      Text('Jam buka: ${d.openHours}',
                          style: Theme.of(context).textTheme.titleMedium),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text('Fasilitas', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: d.facilities
                        .map((f) => Chip(
                              label: Text(f),
                              backgroundColor: AppColors.sand,
                              side: BorderSide.none,
                              avatar: const Icon(Icons.check_circle,
                                  size: 18, color: AppColors.orange),
                            ))
                        .toList(),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        color: Colors.white,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
            child: Row(
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Tiket',
                        style: TextStyle(fontSize: 12, color: Colors.black54)),
                    Text(d.priceText,
                        style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.orange)),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(48)),
                    onPressed: () => _showMessage('${d.name} disimpan ke Favorit'),
                    child: const Text('Simpan'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        minimumSize: const Size.fromHeight(48)),
                    onPressed: () =>
                        _showMessage('Pesanan ${d.name} berhasil dibuat!'),
                    child: const Text('Pesan'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Kotak cuaca terkini: data diambil dari API Open-Meteo.
class _WeatherBox extends StatelessWidget {
  final Future<Weather> future;
  const _WeatherBox({required this.future});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.sand,
        borderRadius: BorderRadius.circular(16),
      ),
      child: FutureBuilder<Weather>(
        future: future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Row(
              children: [
                SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: AppColors.orange)),
                SizedBox(width: 12),
                Text('Memuat cuaca...'),
              ],
            );
          }
          if (snap.hasError || !snap.hasData) {
            return const Row(
              children: [
                Icon(Icons.cloud_off, color: AppColors.deepBrown),
                SizedBox(width: 12),
                Expanded(child: Text('Cuaca tidak tersedia (cek koneksi internet)')),
              ],
            );
          }
          final w = snap.data!;
          return Row(
            children: [
              Text(w.emoji, style: const TextStyle(fontSize: 36)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Cuaca saat ini: ${w.condition}',
                        style: Theme.of(context).textTheme.titleMedium),
                    Text('Angin ${w.windSpeed.toStringAsFixed(1)} km/j',
                        style: const TextStyle(color: Colors.black54)),
                  ],
                ),
              ),
              Text('${w.temperature.toStringAsFixed(0)}°C',
                  style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: AppColors.orange)),
            ],
          );
        },
      ),
    );
  }
}
