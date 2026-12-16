import 'package:flutter/material.dart';
import '/Peran_1/models/barang.dart';
import '../widgets/app_colors.dart';
import '../widgets/item_card.dart';
import '../widgets/empty_view.dart';
// import '../widgets/error_view.dart';
import '../widgets/loading_view.dart';
import 'add_item_screen.dart';
import 'edit_item_screen.dart';

class HomeScreen extends StatefulWidget {
  final List<Barang> barangList;
  final bool isLoading;
  final String? errorMessage;
  final Future<void> Function(Barang barang) onAdd;
  final Future<void> Function(Barang barang) onUpdate;
  final Future<void> Function(int id) onDelete;
  final Future<void> Function(Barang barang, bool status) onToggle;
  final Future<void> Function()? onRetry;

  const HomeScreen({
    super.key,
    required this.barangList,
    required this.onAdd,
    required this.onUpdate,
    required this.onDelete,
    required this.onToggle,
    this.isLoading = false,
    this.errorMessage,
    this.onRetry,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final searchController = TextEditingController();
  String searchText = '';

  List<Barang> get filteredBarang {
    return widget.barangList.where((barang) {
      return barang.namaBarang
          .toLowerCase()
          .contains(searchText.toLowerCase());
    }).toList();
  }

  Future<void> tambahBarang() async {
    final result = await Navigator.push<Barang>(
      context,
      MaterialPageRoute(
        builder: (_) => const AddItemScreen(),
      ),
    );

    if (result != null) {
      await widget.onAdd(result);
    }
  }

  Future<void> editBarang(Barang barang) async {
    final result = await Navigator.push<Barang>(
      context,
      MaterialPageRoute(
        builder: (_) => EditItemScreen(barang: barang),
      ),
    );

    if (result != null) {
      await widget.onUpdate(result);
    }
  }

  Future<void> hapusBarang(Barang barang) async {
    if (barang.idBarang == null) return;

    final yakin = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Barang'),
        content: Text(
          'Hapus ${barang.namaBarang} dari daftar belanja?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (yakin == true) {
      await widget.onDelete(barang.idBarang!);
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selesai = widget.barangList
        .where((barang) => barang.statusDibeli)
        .length;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'Daftar Belanjaan Saya',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.text,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Catat kebutuhan belanja harianmu.',
              style: TextStyle(
                color: AppColors.secondaryText,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 18),
            TextField(
              controller: searchController,
              onChanged: (value) {
                setState(() => searchText = value);
              },
              decoration: InputDecoration(
                hintText: 'Cari barang...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Daftar Belanja',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text,
                  ),
                ),
                Text(
                  '$selesai/${widget.barangList.length} selesai',
                  style: const TextStyle(
                    color: AppColors.secondaryText,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: widget.isLoading
                  ? const LoadingView()
                  : widget.errorMessage != null
                      ? Center(
                          child: Text(widget.errorMessage!),
                        )
                      : filteredBarang.isEmpty
                          ? const EmptyView()
                          : ListView.builder(
                              itemCount: filteredBarang.length,
                              itemBuilder: (context, index) {
                                final barang = filteredBarang[index];

                                return ItemCard(
                                  barang: barang,
                                  onChanged: (value) {
                                    widget.onToggle(
                                      barang,
                                      value ?? false,
                                    );
                                  },
                                  onEdit: () => editBarang(barang),
                                  onDelete: () => hapusBarang(barang),
                                );
                              },
                            ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: tambahBarang,
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}
