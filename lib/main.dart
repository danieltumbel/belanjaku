import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'Peran_1/data/repositories/barang_repository.dart';
import 'Peran_1/data/repositories/barang_repository_impl.dart';
import 'Peran_2/viewmodels/barang_viewmodel.dart';
import 'Peran_3/views/screens/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://lnhpxhufsupsrwxgpxum.supabase.co',
    anonKey: 'sb_publishable_fGKNsUMIbLdBWv48_5acvw_fUHZ42PB',
  );

  final BarangRepository barangRepository = BarangRepositoryImpl(
    client: Supabase.instance.client,
  );

  runApp(MyApp(barangRepository: barangRepository));
}

class MyApp extends StatefulWidget {
  final BarangRepository barangRepository;

  const MyApp({super.key, required this.barangRepository});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final BarangViewModel viewModel;
  final messengerKey = GlobalKey<ScaffoldMessengerState>();

  @override
  void initState() {
    super.initState();
    viewModel = BarangViewModel(widget.barangRepository);
    viewModel.fetchBarangList();
  }

  // Menampilkan pesan error dari ViewModel (kalau ada) lewat SnackBar.
  Future<void> _tampilkanHasil(Future<String?> aksi) async {
    final pesan = await aksi;
    if (pesan != null) {
      messengerKey.currentState?.showSnackBar(SnackBar(content: Text(pesan)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Grocery List',
      debugShowCheckedModeBanner: false,
      scaffoldMessengerKey: messengerKey,
      home: ListenableBuilder(
        listenable: viewModel,
        builder: (context, _) {
          return HomeScreen(
            barangList: viewModel.barangList,
            isLoading: viewModel.sedangMemuat,
            errorMessage:
                viewModel.gagalMemuat ? 'Gagal memuat data barang' : null,
            onRetry: viewModel.fetchBarangList,
            onAdd: (barang) => _tampilkanHasil(viewModel.tambahBarang(barang)),
            onUpdate: (barang) => _tampilkanHasil(viewModel.ubahBarang(barang)),
            onDelete: (id) => _tampilkanHasil(viewModel.hapusBarang(id)),
            onToggle: (barang, status) =>
                _tampilkanHasil(viewModel.ubahStatusDibeli(barang)),
          );
        },
      ),
    );
  }
}