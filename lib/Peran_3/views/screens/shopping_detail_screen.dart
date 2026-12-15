
import 'package:flutter/material.dart';
import '/Peran_1/models/barang.dart';
import '../widgets/item_list.dart';
import '../widgets/loading_view.dart';
import '../widgets/error_view.dart';
import '../widgets/empty_view.dart';

class ShoppingDetailScreen extends StatelessWidget {
  final String title;
  final List<Barang> barangList;
  final bool isLoading;
  final String? errorMessage;
  final VoidCallback onAdd;
  final Function(Barang) onUpdate;
  final Function(int) onDelete;
  final Function(Barang) onToggle;

  const ShoppingDetailScreen({
    super.key,
    required this.title,
    required this.barangList,
    required this.isLoading,
    this.errorMessage,
    required this.onAdd,
    required this.onUpdate,
    required this.onDelete,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2EBDD),
      appBar: AppBar(
        title: Text(title),
        backgroundColor: const Color(0xFFF2EBDD),
        foregroundColor: const Color(0xFF39352F),
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: onAdd,
        backgroundColor: const Color(0xFF8B755D),
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
      body: isLoading
          ? const LoadingView()
          : errorMessage != null
              ? ErrorView(message: errorMessage!)
              : barangList.isEmpty
                  ? const EmptyView()
                  : ItemList(
                      barangList: barangList,
                      onUpdate: onUpdate,
                      onDelete: onDelete,
                      onToggle: onToggle,
                    ),
    );
  }
}
