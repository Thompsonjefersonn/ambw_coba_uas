import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import './providers/product_provider.dart';
import '../screens/product/add_product_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Bungkus aplikasi dengan Provider agar data bisa mengalir ke semua halaman
    return ChangeNotifierProvider(
      create: (context) => ProductProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Smart Inventory Phase 1',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: HomeScreen(),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Daftar Barang")),
      
      // Tombol (+) melayang
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          // Navigasi ke halaman tambah
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => AddProductScreen()),
          );
        },
      ),

      // Menampilkan List Barang
      body: Consumer<ProductProvider>(
        builder: (context, productProvider, child) {
          final items = productProvider.products;

          if (items.isEmpty) {
            return Center(child: Text("Belum ada barang. Tekan + untuk tambah."));
          }

          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              final product = items[index];
              return Card(
                margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text(product.name[0].toUpperCase()), // Inisial nama
                  ),
                  title: Text(product.name),
                  subtitle: Text("Rp ${product.price}"),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      // Hapus item
                      Provider.of<ProductProvider>(context, listen: false)
                          .deleteProduct(product.id);
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}