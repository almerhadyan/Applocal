import 'package:flutter/material.dart';

import '../data/destinations.dart';
import '../models/destination.dart';
import '../state/travel_store.dart';
import '../theme/app_theme.dart';
import '../widgets/copyright_footer.dart';
import '../widgets/destination_card.dart';
import '../widgets/featured_destination_card.dart';
import 'destination_detail_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  String _selectedCategory = 'Semua';
  int _selectedTab = 0;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Destination> get _visibleDestinations {
    final query = _searchController.text.trim().toLowerCase();
    return destinations.where((destination) {
      final matchesCategory =
          _selectedCategory == 'Semua' ||
          destination.category == _selectedCategory;
      final matchesSearch =
          query.isEmpty ||
          destination.name.toLowerCase().contains(query) ||
          destination.location.toLowerCase().contains(query);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  void _openDestination(Destination destination) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DestinationDetailScreen(destination: destination),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: TravelStore.instance,
      builder: (context, _) => Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: IndexedStack(
                  index: _selectedTab,
                  children: [
                    _buildExplorePage(),
                    ProfileScreen(
                      onExplore: () => setState(() => _selectedTab = 0),
                    ),
                  ],
                ),
              ),
              _buildBottomNavigation(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExplorePage() {
    final visibleDestinations = _visibleDestinations;
    return CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverToBoxAdapter(child: _buildHeader()),
        SliverToBoxAdapter(child: _buildCategories()),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 17, 20, 12),
          sliver: SliverToBoxAdapter(
            child: _SectionHeading(
              title: 'Sorotan Musim Gugur',
              action: 'Pilihan Editor',
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 190,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: destinations.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final destination = destinations[index];
                return FeaturedDestinationCard(
                  destination: destination,
                  onTap: () => _openDestination(destination),
                );
              },
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 25, 20, 13),
          sliver: SliverToBoxAdapter(
            child: _SectionHeading(
              title: 'Jelajahi Destinasi',
              action: '${visibleDestinations.length} tempat',
              actionIcon: Icons.local_fire_department_rounded,
            ),
          ),
        ),
        if (visibleDestinations.isEmpty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Text('Destinasi tidak ditemukan. Coba kata kunci lain.'),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 22),
            sliver: SliverList.separated(
              itemCount: visibleDestinations.length,
              separatorBuilder: (_, _) => const SizedBox(height: 9),
              itemBuilder: (context, index) {
                final destination = visibleDestinations[index];
                final store = TravelStore.instance;
                return DestinationCard(
                  destination: destination,
                  isFavorite: store.isFavorite(destination),
                  onTap: () => _openDestination(destination),
                  onFavorite: () => store.toggleFavorite(destination),
                );
              },
            ),
          ),
      ],
    );
  }

  Widget _buildHeader() {
    return SizedBox(
      height: 177,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            height: 137,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFD9561E), Color(0xFFB63D16)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.explore_rounded,
                      color: Colors.white,
                      size: 15,
                    ),
                    const SizedBox(width: 5),
                    const Text(
                      'Jelajah Nusantara',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.9),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.55),
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.person_rounded,
                        color: burntOrange,
                        size: 23,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 9),
                const Text.rich(
                  TextSpan(
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 23,
                      fontWeight: FontWeight.w800,
                      height: 1.1,
                      letterSpacing: -0.5,
                    ),
                    children: [
                      TextSpan(text: 'Mau ke mana '),
                      TextSpan(
                        text: 'hari ini?',
                        style: TextStyle(
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: 0,
            child: TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Cari pantai, gunung, atau danau...',
                hintStyle: const TextStyle(fontSize: 12, color: muted),
                prefixIcon: const Icon(
                  Icons.search_rounded,
                  color: burntOrange,
                  size: 20,
                ),
                suffixIcon: _searchController.text.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Hapus pencarian',
                        onPressed: () {
                          _searchController.clear();
                          setState(() {});
                        },
                        icon: const Icon(Icons.close_rounded, size: 18),
                      ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(17),
                  borderSide: const BorderSide(color: Color(0xFFF0E8DE)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(17),
                  borderSide: const BorderSide(color: Color(0xFFF0E8DE)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(17),
                  borderSide: const BorderSide(color: burntOrange, width: 1.3),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategories() {
    const categories = ['Semua', 'Pantai', 'Gunung', 'Danau'];
    const icons = [
      Icons.grid_view_rounded,
      Icons.waves_rounded,
      Icons.landscape_rounded,
      Icons.water_rounded,
    ];

    return SizedBox(
      height: 54,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 2),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category == _selectedCategory;
          return ChoiceChip(
            avatar: Icon(
              icons[index],
              size: 14,
              color: isSelected ? Colors.white : burntOrange,
            ),
            label: Text(category),
            selected: isSelected,
            showCheckmark: false,
            onSelected: (_) => setState(() => _selectedCategory = category),
            selectedColor: burntOrange,
            backgroundColor: Colors.white,
            side: BorderSide(
              color: isSelected ? burntOrange : const Color(0xFFEEDFD4),
            ),
            labelStyle: TextStyle(
              color: isSelected ? Colors.white : ink,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 54,
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: const Color(0xFF28170F),
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF28170F).withValues(alpha: 0.14),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              children: [
                _BottomNavigationItem(
                  icon: Icons.home_rounded,
                  label: 'Home',
                  isSelected: _selectedTab == 0,
                  onTap: () => setState(() => _selectedTab = 0),
                ),
                _BottomNavigationItem(
                  icon: Icons.person_rounded,
                  label: 'Profil',
                  isSelected: _selectedTab == 1,
                  onTap: () => setState(() => _selectedTab = 1),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          const CopyrightFooter(),
        ],
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.title,
    required this.action,
    this.actionIcon,
  });

  final String title;
  final String action;
  final IconData? actionIcon;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: ink,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        if (actionIcon != null) ...[
          Icon(actionIcon, size: 13, color: burntOrange),
          const SizedBox(width: 3),
        ],
        Text(
          action,
          style: const TextStyle(
            color: burntOrange,
            fontSize: 10,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _BottomNavigationItem extends StatelessWidget {
  const _BottomNavigationItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Center(
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(25),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 9),
            decoration: BoxDecoration(
              color: isSelected ? burntOrange : Colors.transparent,
              borderRadius: BorderRadius.circular(25),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  size: 16,
                  color: isSelected ? Colors.white : Colors.white70,
                ),
                const SizedBox(width: 6),
                Text(
                  label,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.white70,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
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
