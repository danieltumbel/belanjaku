import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:belanjaku/Peran_1/models/barang.dart';
import 'package:belanjaku/Peran_3/views/screens/home_screen.dart';
import 'package:belanjaku/Peran_3/views/widgets/loading_view.dart';
import 'package:belanjaku/Peran_3/views/widgets/empty_view.dart';

void main() {
  Widget buatHomeScreen({
    List<Barang> barangList = const [],
    bool isLoading = false,
    String? errorMessage,
    Future<void> Function(Barang, bool)? onToggle,
  }) {
    return MaterialApp(
      home: HomeScreen(
        barangList: barangList,
        isLoading: isLoading,
        errorMessage: errorMessage,
        onAdd: (barang) async {},
        onUpdate: (barang) async {},
        onDelete: (id) async {},
        onToggle: onToggle ?? (barang, status) async {},
      ),
    );
  }

  testWidgets('Menampilkan halaman utama', (tester) async {
    await tester.pumpWidget(buatHomeScreen());

    expect(find.text('My Grocery List'), findsOneWidget);
    expect(find.text('Daftar Belanja'), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsOneWidget);
  });

  testWidgets('Menampilkan loading', (tester) async {
    await tester.pumpWidget(
      buatHomeScreen(isLoading: true),
    );

    expect(find.byType(LoadingView), findsOneWidget);
  });

  testWidgets('Menampilkan pesan error', (tester) async {
    await tester.pumpWidget(
      buatHomeScreen(errorMessage: 'Gagal mengambil data'),
    );

    expect(find.text('Gagal mengambil data'), findsOneWidget);
  });

  testWidgets('Menampilkan data kosong', (tester) async {
    await tester.pumpWidget(buatHomeScreen());

    expect(find.byType(EmptyView), findsOneWidget);
  });

  testWidgets('Menampilkan daftar barang', (tester) async {
    final barangList = [
      Barang(namaBarang: 'Beras', jumlah: 2, satuan: 'kg'),
    ];

    await tester.pumpWidget(
      buatHomeScreen(barangList: barangList),
    );

    expect(find.text('Beras'), findsOneWidget);
  });

  testWidgets('Pencarian barang berfungsi', (tester) async {
    final barangList = [
      Barang(namaBarang: 'Beras', jumlah: 2, satuan: 'kg'),
      Barang(namaBarang: 'Gula', jumlah: 1, satuan: 'kg'),
    ];

    await tester.pumpWidget(
      buatHomeScreen(barangList: barangList),
    );

    await tester.enterText(find.byType(TextField), 'Beras');
    await tester.pump();

    expect(find.text('Beras'), findsOneWidget);
    expect(find.text('Gula'), findsNothing);
  });

  testWidgets('Checkbox meneruskan perubahan status', (tester) async {
    final barangList = [
      Barang(namaBarang: 'Beras', jumlah: 2, satuan: 'kg'),
    ];

    bool? statusBerubah;

    await tester.pumpWidget(
      buatHomeScreen(
        barangList: barangList,
        onToggle: (barang, status) async {
          statusBerubah = status;
        },
      ),
    );

    await tester.tap(find.byType(Checkbox));
    await tester.pump();

    expect(statusBerubah, true);
  });
}
