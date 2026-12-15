import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:belanjaku/Peran_1/models/barang.dart';
import 'package:belanjaku/Peran_3/views/widgets/item_card.dart';

void main() {
  testWidgets('Menampilkan informasi barang', (tester) async {
    final barang = Barang(
      namaBarang: 'Beras',
      jumlah: 2,
      satuan: 'kg',
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ItemCard(
            barang: barang,
            onChanged: (value) {},
            onEdit: () {},
            onDelete: () {},
          ),
        ),
      ),
    );

    expect(find.text('Beras'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('kg'), findsOneWidget);
  });

  testWidgets('Checkbox dapat ditekan', (tester) async {
    final barang = Barang(
      namaBarang: 'Beras',
      jumlah: 2,
      satuan: 'kg',
    );

    bool? status;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ItemCard(
            barang: barang,
            onChanged: (value) {
              status = value;
            },
            onEdit: () {},
            onDelete: () {},
          ),
        ),
      ),
    );

    await tester.tap(find.byType(Checkbox));
    await tester.pump();

    expect(status, true);
  });

  testWidgets('Tombol edit dan hapus menjalankan callback', (tester) async {
    final barang = Barang(
      namaBarang: 'Beras',
      jumlah: 2,
      satuan: 'kg',
    );

    bool editDipanggil = false;
    bool hapusDipanggil = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ItemCard(
            barang: barang,
            onChanged: (value) {},
            onEdit: () {
              editDipanggil = true;
            },
            onDelete: () {
              hapusDipanggil = true;
            },
          ),
        ),
      ),
    );

    await tester.tap(find.byIcon(Icons.edit));
    await tester.pump();

    await tester.tap(find.byIcon(Icons.delete));
    await tester.pump();

    expect(editDipanggil, true);
    expect(hapusDipanggil, true);
  });
}
