import 'package:flutter/material.dart';

import '../data/destinations.dart';
import '../state/travel_store.dart';
import '../theme/app_theme.dart';
import 'destination_collection_screen.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.onExplore});

  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final store = TravelStore.instance;
    return AnimatedBuilder(
      animation: store,
      builder: (context, _) => ListView(
        padding: EdgeInsets.zero,
        children: [
          _ProfileHeader(onExplore: onExplore),
          Transform.translate(
            offset: const Offset(0, -26),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: _ProfileSummaryCard(
                name: store.userName,
                email: store.userEmail,
                destinationCount: destinations.length,
                favoriteCount: store.favorites.length,
                historyCount: store.history.length,
                onEditName: () => _editName(context, store),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 0, 18, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'AKUN PENJELAJAH',
                  style: TextStyle(
                    color: muted,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 10),
                _ProfileMenuItem(
                  icon: Icons.favorite_border_rounded,
                  label: 'Favorit',
                  subtitle: 'Destinasi wisata yang disimpan',
                  count: store.favorites.length,
                  onTap: () => _openCollection(
                    context,
                    DestinationCollection.favorites,
                  ),
                ),
                _ProfileMenuItem(
                  icon: Icons.history_rounded,
                  label: 'Riwayat',
                  subtitle: 'Perjalanan & destinasi sebelumnya',
                  count: store.history.length,
                  onTap: () => _openCollection(
                    context,
                    DestinationCollection.history,
                  ),
                ),
                _ProfileMenuItem(
                  icon: Icons.settings_outlined,
                  label: 'Pengaturan',
                  subtitle: 'Preferensi akun dan notifikasi',
                  onTap: () => _showComingSoon(context),
                ),
                const SizedBox(height: 7),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: TextButton.icon(
                    onPressed: () => Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute<void>(
                        builder: (_) => const LoginScreen(),
                      ),
                      (route) => false,
                    ),
                    icon: const Icon(Icons.logout_rounded, size: 17),
                    label: const Text('Keluar'),
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFFB34331),
                      backgroundColor: const Color(0xFFFFE3DD),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _editName(BuildContext context, TravelStore store) {
    showDialog<void>(
      context: context,
      builder: (_) => _EditNameDialog(initialName: store.userName),
    );
  }

  void _openCollection(
    BuildContext context,
    DestinationCollection collection,
  ) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DestinationCollectionScreen(collection: collection),
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Menu ini akan segera hadir.')),
      );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({required this.onExplore});

  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 166,
      padding: const EdgeInsets.fromLTRB(20, 13, 20, 0),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFD9561E), Color(0xFFAA3514)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -50,
            right: -25,
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.1),
                  width: 1.2,
                ),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text(
                    'Akun Penjelajah',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: onExplore,
                    style: TextButton.styleFrom(
                      foregroundColor: burntOrange,
                      backgroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 13,
                        vertical: 6,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    child: const Text('Jelajah'),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              const Text.rich(
                TextSpan(
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                  children: [
                    TextSpan(text: 'Profil '),
                    TextSpan(
                      text: 'Saya',
                      style: TextStyle(
                        fontFamily: 'serif',
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProfileSummaryCard extends StatelessWidget {
  const _ProfileSummaryCard({
    required this.name,
    required this.email,
    required this.destinationCount,
    required this.favoriteCount,
    required this.historyCount,
    required this.onEditName,
  });

  final String name;
  final String email;
  final int destinationCount;
  final int favoriteCount;
  final int historyCount;
  final VoidCallback onEditName;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(17, 16, 17, 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFF0DFD3)),
        boxShadow: [
          BoxShadow(
            color: ink.withValues(alpha: 0.1),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 68,
            height: 68,
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              color: Color(0xFFFFEEE3),
              shape: BoxShape.circle,
            ),
            child: const CircleAvatar(
              backgroundColor: Color(0xFFFFD8B9),
              child: Icon(
                Icons.person_rounded,
                color: burntOrange,
                size: 39,
              ),
            ),
          ),
          const SizedBox(height: 7),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: ink,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              IconButton(
                tooltip: 'Edit nama',
                onPressed: onEditName,
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints.tightFor(
                  width: 30,
                  height: 30,
                ),
                icon: const Icon(
                  Icons.edit_outlined,
                  color: burntOrange,
                  size: 16,
                ),
              ),
            ],
          ),
          Text(
            email,
            style: const TextStyle(color: muted, fontSize: 11),
          ),
          const SizedBox(height: 13),
          const Divider(height: 1, color: Color(0xFFF0DFD3)),
          const SizedBox(height: 11),
          Row(
            children: [
              Expanded(
                child: _ProfileStat(
                  value: destinationCount,
                  label: 'Destinasi',
                ),
              ),
              const _StatDivider(),
              Expanded(
                child: _ProfileStat(value: favoriteCount, label: 'Favorit'),
              ),
              const _StatDivider(),
              Expanded(
                child: _ProfileStat(value: historyCount, label: 'Dikunjungi'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({required this.value, required this.label});

  final int value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value.toString().padLeft(2, '0'),
          style: const TextStyle(
            color: burntOrange,
            fontSize: 15,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(color: muted, fontSize: 9),
        ),
      ],
    );
  }
}

class _StatDivider extends StatelessWidget {
  const _StatDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 28,
      color: const Color(0xFFF0DFD3),
    );
  }
}

class _ProfileMenuItem extends StatelessWidget {
  const _ProfileMenuItem({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.onTap,
    this.count,
  });

  final IconData icon;
  final String label;
  final String subtitle;
  final VoidCallback onTap;
  final int? count;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: const BorderSide(color: Color(0xFFF0DFD3)),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 11, vertical: 2),
        leading: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: const Color(0xFFFFEEE3),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: burntOrange, size: 19),
        ),
        title: Text(
          label,
          style: const TextStyle(
            color: ink,
            fontSize: 12,
            fontWeight: FontWeight.w800,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: muted, fontSize: 10),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (count != null) ...[
              Text(
                '$count',
                style: const TextStyle(
                  color: burntOrange,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: 5),
            ],
            const Icon(
              Icons.chevron_right_rounded,
              color: muted,
              size: 19,
            ),
          ],
        ),
      ),
    );
  }
}

class _EditNameDialog extends StatefulWidget {
  const _EditNameDialog({required this.initialName});

  final String initialName;

  @override
  State<_EditNameDialog> createState() => _EditNameDialogState();
}

class _EditNameDialogState extends State<_EditNameDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialName);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    TravelStore.instance.updateUserName(_controller.text);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Ubah nama pengguna'),
      content: Form(
        key: _formKey,
        child: TextFormField(
          controller: _controller,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(
            labelText: 'Nama pengguna',
            hintText: 'Masukkan nama',
          ),
          validator: (value) => value == null || value.trim().isEmpty
              ? 'Nama tidak boleh kosong'
              : null,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: _save,
          style: FilledButton.styleFrom(backgroundColor: burntOrange),
          child: const Text('Simpan'),
        ),
      ],
    );
  }
}
