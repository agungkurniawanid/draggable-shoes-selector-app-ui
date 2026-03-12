import 'package:flutter/material.dart';

class Sepatu {
  final String foto;
  final String nama;
  final String harga;
  final Color accentColor;

  Sepatu({
    required this.foto,
    required this.nama,
    required this.harga,
    required this.accentColor,
  });

  static List<Sepatu> getSepatu() {
    return [
      Sepatu(
        foto: "Green 1.png",
        nama: "Air Max Verde",
        harga: "Rp 1.299.000",
        accentColor: const Color(0xFF4CAF50),
      ),
      Sepatu(
        foto: "nike main.png",
        nama: "Air Force 1",
        harga: "Rp 1.499.000",
        accentColor: const Color(0xFF2196F3),
      ),
      Sepatu(
        foto: "Shoe 1.png",
        nama: "React Element",
        harga: "Rp 1.899.000",
        accentColor: const Color(0xFFE91E63),
      ),
      Sepatu(
        foto: "toppng.png",
        nama: "Zoom Pegasus",
        harga: "Rp 1.699.000",
        accentColor: const Color(0xFFFF9800),
      ),
      Sepatu(
        foto: "Yellow Shoe.png",
        nama: "Air Jordan",
        harga: "Rp 2.199.000",
        accentColor: const Color(0xFFFFEB3B),
      ),
    ];
  }
}
