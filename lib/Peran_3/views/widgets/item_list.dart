
import 'package:flutter/material.dart';
import '/Peran_1/models/barang.dart';
import 'item_card.dart';

class ItemList extends StatelessWidget {
  final List<Barang> barangList;
  final Function(Barang) onUpdate;
  final Function(int) onDelete;
  final Function(Barang) onToggle;

  const ItemList({
    super.key,
    required this.barangList,
    required this.onUpdate,
    required this.onDelete,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: barangList.length,
      itemBuilder: (context, index) {
        final barang = barangList[index];

        return ItemCard(
          barang: barang,
          onChanged: (value) {
            if (value != null) {
              onToggle(
                barang.copyWith(statusDibeli: value),
              );
            }
          },
          onEdit: () => onUpdate(barang),
          onDelete: () {
            if (barang.idBarang != null) {
              onDelete(barang.idBarang!);
            }
          },
        );
      },
    );
  }
}
