import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyAppBar extends StatelessWidget {
  const MyAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Menu button
              _IconButton(
                icon: Icons.grid_view_rounded,
                color: const Color(0xFFEEEEF5),
                iconColor: const Color(0xFF1A1A2E),
              ),
              // Nike logo
              Image.asset(
                "assets/nike_icon_mark.png",
                width: 64,
                color: Colors.black,
              ),
              // Cart button
              _IconButton(
                icon: Icons.shopping_bag_outlined,
                color: const Color(0xFFFF5722),
                iconColor: Colors.white,
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            "Nike Collection",
            style: GoogleFonts.poppins(
              color: Colors.black87,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              letterSpacing: 2,
            ),
          ),
          Text(
            "Select Your\nPerfect Pair",
            style: GoogleFonts.poppins(
              color: const Color(0xFF1A1A2E),
              fontSize: 28,
              fontWeight: FontWeight.w800,
              height: 1.1,
            ),
          ),
        ],
      ),
    );
  }
}

class _IconButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final Color iconColor;

  const _IconButton({
    required this.icon,
    required this.color,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(icon, color: iconColor, size: 20),
    );
  }
}
