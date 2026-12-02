import 'package:flutter_test/flutter_test.dart';
import 'package:ujikom_flutter_almer/main.dart';

void main() {
  testWidgets('Splash menampilkan nama aplikasi', (WidgetTester tester) async {
    await tester.pumpWidget(const JelajahApp());
    expect(find.text('Jelajah Nusantara'), findsOneWidget);
    // Habiskan timer splash 3 detik agar tidak ada timer tertunda.
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
  });
}
