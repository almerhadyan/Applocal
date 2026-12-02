import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localtour/app.dart';

void main() {
  Future<void> openLogin(WidgetTester tester) async {
    await tester.pumpWidget(const JelajahNusantaraApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Masuk ke Akun'));
    await tester.pumpAndSettle();
  }

  testWidgets('Onboarding pages advance and validate login fields', (
    tester,
  ) async {
    await tester.pumpWidget(const JelajahNusantaraApp());
    await tester.pumpAndSettle();
    expect(find.text('Temukan Surga'), findsOneWidget);
    expect(find.text('Tersembunyi'), findsOneWidget);

    await tester.tap(find.text('Lanjut'));
    await tester.pumpAndSettle();
    expect(find.text('Petualangan alam'), findsOneWidget);

    await tester.tap(find.text('Lanjut'));
    await tester.pumpAndSettle();
    expect(find.text('Liburan lokal'), findsOneWidget);

    await tester.tap(find.text('Mulai Jelajah'));
    await tester.pumpAndSettle();
    expect(find.text('Selamat Datang Kembali'), findsOneWidget);

    await tester.ensureVisible(find.text('Masuk'));
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();
    expect(find.text('Email tidak boleh kosong'), findsOneWidget);
    expect(find.text('Kata sandi tidak boleh kosong'), findsOneWidget);
  });

  testWidgets('Login opens destination detail with selected data', (
    tester,
  ) async {
    await openLogin(tester);
    await tester.enterText(
      find.byType(TextFormField).at(0),
      'jelajah@email.com',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'nusantara123');
    await tester.ensureVisible(find.text('Masuk'));
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();

    expect(find.text('Mau ke mana hari ini?'), findsOneWidget);
    await tester.tap(find.text('Raja Ampat').first);
    await tester.pumpAndSettle();

    expect(find.text('Papua Barat Daya'), findsOneWidget);
    expect(find.text('Mulai Rp500.000'), findsOneWidget);
    expect(find.text('Tentang tempat ini'), findsOneWidget);
  });

  testWidgets('Favorite and recently viewed places appear in profile lists', (
    tester,
  ) async {
    await openLogin(tester);
    await tester.enterText(
      find.byType(TextFormField).at(0),
      'jelajah@email.com',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'nusantara123');
    await tester.ensureVisible(find.text('Masuk'));
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Raja Ampat').first);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Kembali'));
    await tester.pumpAndSettle();

    await tester.drag(
      find.byType(CustomScrollView).first,
      const Offset(0, -420),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Simpan favorit').first);
    await tester.pumpAndSettle();
    expect(find.byTooltip('Hapus dari favorit'), findsOneWidget);

    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Favorit').last);
    await tester.pumpAndSettle();
    expect(find.text('Raja Ampat'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Riwayat').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Riwayat').last);
    await tester.pumpAndSettle();
    expect(find.text('Raja Ampat'), findsOneWidget);
  });

  testWidgets('Destination booking confirms a demo order', (tester) async {
    await openLogin(tester);
    await tester.enterText(
      find.byType(TextFormField).at(0),
      'jelajah@email.com',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'nusantara123');
    await tester.ensureVisible(find.text('Masuk'));
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Raja Ampat').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pesan Tiket'));
    await tester.pumpAndSettle();

    expect(find.text('Konfirmasi pemesanan'), findsOneWidget);
    expect(
      find.text('Pemesanan demo. Tidak ada pembayaran yang diproses.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Konfirmasi Pesanan'));
    await tester.pumpAndSettle();
    expect(
      find.text('Pesanan demo untuk Raja Ampat berhasil dibuat.'),
      findsOneWidget,
    );
  });

  testWidgets('Profile navigation can return to login', (tester) async {
    await openLogin(tester);
    await tester.enterText(
      find.byType(TextFormField).at(0),
      'jelajah@email.com',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'nusantara123');
    await tester.ensureVisible(find.text('Masuk'));
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();
    expect(find.text('Raka Pratama'), findsOneWidget);
    expect(find.text('raka.pratama@jelajah.id'), findsOneWidget);

    await tester.ensureVisible(find.text('Keluar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Keluar'));
    await tester.pumpAndSettle();
    expect(
      find.text('Selamat Datang Kembali', findRichText: true),
      findsOneWidget,
    );
  });

  testWidgets('Profile name can be edited', (tester) async {
    await openLogin(tester);
    await tester.enterText(
      find.byType(TextFormField).at(0),
      'jelajah@email.com',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'nusantara123');
    await tester.ensureVisible(find.text('Masuk'));
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Edit nama'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'Nadia Putri');
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();

    expect(find.text('Nadia Putri'), findsOneWidget);
  });
}
