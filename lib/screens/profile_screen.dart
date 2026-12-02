import 'package:flutter/material.dart';
import '../theme.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final menus = const [
      (Icons.favorite_border, 'Favorit'),
      (Icons.history, 'Riwayat'),
      (Icons.settings_outlined, 'Pengaturan'),
    ];

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 12),
            CircleAvatar(
              radius: 56,
              backgroundColor: AppColors.sand,
              backgroundImage: const AssetImage('assets/images/avatar.png'),
            ),
            const SizedBox(height: 14),
            Text('Petualang Nusantara',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 4),
            const Text('petualang@jelajah.id',
                style: TextStyle(color: Colors.black54)),
            const SizedBox(height: 28),
            ...menus.map(
              (m) => Card(
                color: Colors.white,
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                child: ListTile(
                  leading: Icon(m.$1, color: AppColors.orange),
                  title: Text(m.$2,
                      style: Theme.of(context).textTheme.titleMedium),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {}, // tampilan saja
                ),
              ),
            ),
            const SizedBox(height: 20),
            OutlinedButton.icon(
              icon: const Icon(Icons.logout),
              label: const Text('Keluar'),
              onPressed: () => Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
