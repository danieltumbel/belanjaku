
import 'package:flutter/material.dart';
import '/Peran_1/models/barang.dart';
import '../widgets/app_colors.dart';

class EditItemScreen extends StatefulWidget {
  final Barang barang;

  const EditItemScreen({
    super.key,
    required this.barang,
  });

  @override
  State<EditItemScreen> createState() => _EditItemScreenState();
}

class _EditItemScreenState extends State<EditItemScreen> {
  late TextEditingController namaController;
  late TextEditingController jumlahController;
  late String satuan;

  @override
  void initState() {
    super.initState();
    namaController = TextEditingController(
      text: widget.barang.namaBarang,
    );
    jumlahController = TextEditingController(
      text: widget.barang.jumlah.toString(),
    );
    satuan = widget.barang.satuan;
  }

  void simpanPerubahan() {
    final jumlah = int.tryParse(jumlahController.text);

    if (namaController.text.trim().isEmpty ||
        jumlah == null ||
        jumlah < 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Periksa kembali data barang.'),
        ),
      );
      return;
    }

    final barang = widget.barang.copyWith(
      namaBarang: namaController.text.trim(),
      jumlah: jumlah,
      satuan: satuan,
    );

    Navigator.pop(context, barang);
  }

  @override
  void dispose() {
    namaController.dispose();
    jumlahController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Edit Barang'),
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.text,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Nama Barang'),
            const SizedBox(height: 8),
            TextField(
              controller: namaController,
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Jumlah'),
            const SizedBox(height: 8),
            TextField(
              controller: jumlahController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Satuan'),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: satuan,
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
              items: ['pcs', 'kg', 'gram', 'liter', 'bungkus', 'botol']
                  .map((item) => DropdownMenuItem(
                        value: item,
                        child: Text(item),
                      ))
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => satuan = value);
                }
              },
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: simpanPerubahan,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.white,
                  elevation: 0,
                ),
                child: const Text('Simpan Perubahan'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
