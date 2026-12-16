import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// import 'package:belanjaku/Peran_1/models/barang.dart';
import 'package:belanjaku/Peran_3/views/screens/home_screen.dart';
import 'package:belanjaku/Peran_3/views/screens/add_item_screen.dart';

void main() {
  testWidgets('Tombol tambah membuka halaman tambah barang', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: HomeScreen(
          barangList: [],
          onAdd: (barang) async {},
          onUpdate: (barang) async {},
          onDelete: (id) async {},
          onToggle: (barang, status) async {},
        ),
      ),
    );

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    expect(find.byType(AddItemScreen), findsOneWidget);
  });
}
