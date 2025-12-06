import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/product_provider.dart';

class AddProductScreen extends StatefulWidget {
  @override
  _AddProductScreenState createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _formKey = GlobalKey<FormState>(); // Untuk validasi
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();

  void _submitData() {
    if (_formKey.currentState!.validate()) {
      // Panggil Provider untuk simpan data
      Provider.of<ProductProvider>(context, listen: false).addProduct(
        _nameController.text,
        int.parse(_priceController.text),
      );

      // Kembali ke halaman Home setelah simpan
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tambah Barang")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Input Nama
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(labelText: 'Nama Barang'),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Nama harus diisi';
                  return null;
                },
              ),
              SizedBox(height: 10),
              // Input Harga
              TextFormField(
                controller: _priceController,
                decoration: InputDecoration(labelText: 'Harga (Rp)'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Harga harus diisi';
                  if (int.tryParse(value) == null) return 'Masukkan angka valid';
                  return null;
                },
              ),
              SizedBox(height: 20),
              // Tombol Simpan
              ElevatedButton(
                onPressed: _submitData,
                child: Text("Simpan Produk"),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50), // Tombol lebar
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}