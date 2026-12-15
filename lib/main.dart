import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'Peran_3/views/screens/home_screen.dart';

// import 'data/datasources/barang_remote_datasource.dart';
import 'Peran_1/data/repositories/barang_repository_impl.dart';
import 'Peran_1/data/repositories/barang_repository.dart';

Future<void> main() async {
  // Wajib dipanggil sebelum operasi async / plugin native (seperti Supabase)
  WidgetsFlutterBinding.ensureInitialized();

  // Menginisialisasi instance singleton Supabase sebelum runApp
  await Supabase.initialize(
    url: 'https://lnhpxhufsupsrwxgpxum.supabase.co',
    anonKey: 'sb_publishable_fGKNsUMIbLdBWv48_5acvw_fUHZ42PB',
  );

  // Membuat instance repository dari SupabaseClient untuk diberikan ke ViewModel
  final supabaseClient = Supabase.instance.client;
  final BarangRepository barangRepository = BarangRepositoryImpl(
    client: supabaseClient,
  );

  runApp(MyApp(barangRepository: barangRepository));
}

class MyApp extends StatelessWidget {
  final BarangRepository barangRepository;

  const MyApp({super.key, required this.barangRepository});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Daftar Belanja',
      debugShowCheckedModeBanner: false,
      home: HomeScreen(
        barangList: [],
        isLoading: false,
        errorMessage: null,
        onAdd: (barang) async {},
        onUpdate: (barang) async {},
        onDelete: (id) async {},
        onToggle: (barang, status) async {},
      ),
    );
  }
}
