// Tes sederhana untuk main.dart praktikum 7.
// (Di modul, isi file ini diminta dihapus. Di sini diganti tes yang sesuai
//  dengan main.dart supaya perintah "flutter test" tetap berjalan.)
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:widget_dasar/main.dart';

void main() {
  testWidgets('Action button mengganti gambar', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Demo Action Button'), findsOneWidget);
    expect(find.byIcon(Icons.anchor), findsOneWidget);
    await tester.tap(find.byIcon(Icons.anchor));
    await tester.pump();
    final HomeState state = tester.state(find.byType(Home));
    expect(state.fileName, 'images/logo_vokasi.jpg');
  });
}
