
import 'package:flutter/material.dart';

class ShoppingListScreen extends StatelessWidget {
  final List<String> shoppingLists;
  final Function(String) onSelect;
  final VoidCallback? onAdd;

  const ShoppingListScreen({
    super.key,
    required this.shoppingLists,
    required this.onSelect,
    this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2EBDD),
      appBar: AppBar(
        title: const Text('Shopping Lists'),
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
      body: shoppingLists.isEmpty
          ? const Center(
              child: Text('No shopping lists yet'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: shoppingLists.length,
              itemBuilder: (context, index) {
                final item = shoppingLists[index];

                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: const Icon(
                      Icons.shopping_bag_outlined,
                      color: Color(0xFF8B755D),
                    ),
                    title: Text(
                      item,
                      style: const TextStyle(
                        color: Color(0xFF39352F),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => onSelect(item),
                  ),
                );
              },
            ),
    );
  }
}
