// Tes sederhana: memastikan aplikasi praktikum 6 tampil dengan benar.
// Jalankan: flutter test
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_test_app/main.dart';

void main() {
  testWidgets('Menampilkan judul dan teks', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('TI-RPL'), findsOneWidget);
    expect(find.text('Competence for competition!'), findsOneWidget);
  });
}
