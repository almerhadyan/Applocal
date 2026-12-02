import 'package:flutter/material.dart';
import '../models/destination.dart';
import '../theme.dart';
import '../widgets/destination_card.dart';
import 'detail_screen.dart';
import 'profile_screen.dart';

/// Kerangka halaman utama + Bottom Navigation (Home & Profil).
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: const [_HomeBody(), ProfileScreen()],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        backgroundColor: Colors.white,
        indicatorColor: AppColors.sand,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: AppColors.orange),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: AppColors.orange),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

class _HomeBody extends StatefulWidget {
  const _HomeBody();

  @override
  State<_HomeBody> createState() => _HomeBodyState();
}

class _HomeBodyState extends State<_HomeBody> {
  String _category = 'Semua';
  String _query = '';

  List<Destination> get _filtered => destinations.where((d) {
        final okCat = _category == 'Semua' || d.category == _category;
        final okQuery = d.name.toLowerCase().contains(_query.toLowerCase());
        return okCat && okQuery;
      }).toList();

  @override
  Widget build(BuildContext context) {
    final items = _filtered;
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Halo, Petualang! 👋',
                    style: TextStyle(fontSize: 14, color: Colors.black54)),
                const SizedBox(height: 4),
                Text('Mau jelajah ke mana hari ini?',
                    style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: 16),
                TextField(
                  onChanged: (v) => setState(() => _query = v),
                  decoration: const InputDecoration(
                    hintText: 'Cari destinasi...',
                    prefixIcon: Icon(Icons.search, color: AppColors.orange),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          // Kategori
          SizedBox(
            height: 42,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final c = categories[i];
                final selected = c == _category;
                return ChoiceChip(
                  label: Text(c),
                  selected: selected,
                  showCheckmark: false,
                  selectedColor: AppColors.orange,
                  backgroundColor: AppColors.sand,
                  side: BorderSide.none,
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : AppColors.deepBrown,
                    fontWeight: FontWeight.w600,
                  ),
                  onSelected: (_) => setState(() => _category = c),
                );
              },
            ),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: items.isEmpty
                ? const Center(child: Text('Destinasi tidak ditemukan'))
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                      childAspectRatio: 0.72,
                    ),
                    itemCount: items.length,
                    itemBuilder: (_, i) => DestinationCard(
                      destination: items[i],
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => DetailScreen(destination: items[i]),
                        ),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
