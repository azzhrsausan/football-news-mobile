import 'package:flutter/material.dart';
import 'package:football_news/screens/menu.dart' show ItemHomepage;
import 'package:football_news/screens/newslist_form.dart';

class ItemCard extends StatelessWidget {
  // Menampilkan kartu dengan ikon dan nama.
  final ItemHomepage item;

  const ItemCard(this.item, {super.key});

  // Warna berbeda per tombol (optional: sesuaikan nama yang kamu pakai)
  Color _backgroundFor(ItemHomepage item) {
    switch (item.name) {
      case 'All Products':
        return Colors.blue;      // biru
      case 'My Products':
        return Colors.green;     // hijau
      case 'Create Product':
        return Colors.red;       // merah
      default:
        return Colors.blueAccent; // fallback
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: _backgroundFor(item),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: () {
          // Snackbar info
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(content: Text("Kamu telah menekan tombol ${item.name}!")),
            );

          // Contoh navigasi jika tombol tertentu ditekan
          if (item.name == 'Add News') {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const NewsFormPage()),
            );
          }
        },
        child: Container(
          padding: const EdgeInsets.all(8),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item.icon, color: Colors.white, size: 30),
                const SizedBox(height: 3),
                Text(
                  item.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
