import 'package:draggable_shoes_selector_app/models/sandal.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CardSaya extends StatelessWidget {
  final Sepatu? selectedShoe;
  final Function(Sepatu) onDrag;

  const CardSaya({super.key, this.selectedShoe, required this.onDrag});

  @override
  Widget build(BuildContext context) {
    final List<Sepatu> sendal = Sepatu.getSepatu();

    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFFEEEEF5),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
        ),
      ),
      padding: const EdgeInsets.only(top: 12, bottom: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Bottom sheet handle
          Center(
            child: Container(
              width: 36,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.black12,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          // Section header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Our Collection",
                  style: GoogleFonts.poppins(
                    color: const Color(0xFF1A1A2E),
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  "${sendal.length} items",
                  style: GoogleFonts.poppins(
                    color: Colors.black45,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          // Horizontal shoe list
          SizedBox(
            height: 132,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: sendal.length,
              itemBuilder: (context, index) {
                final shoe = sendal[index];
                final isSelected = selectedShoe?.foto == shoe.foto;
                return _ShoeCard(
                  shoe: shoe,
                  isSelected: isSelected,
                  onDrag: onDrag,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ShoeCard extends StatelessWidget {
  final Sepatu shoe;
  final bool isSelected;
  final Function(Sepatu) onDrag;

  const _ShoeCard({
    required this.shoe,
    required this.isSelected,
    required this.onDrag,
  });

  Widget _cardContent() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          "assets/${shoe.foto}",
          width: 72,
          height: 62,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 6),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            shoe.nama,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              color: Colors.black54,
              fontSize: 9,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: 108,
        decoration: BoxDecoration(
          color: isSelected
              ? shoe.accentColor.withValues(alpha: 0.12)
              : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? shoe.accentColor.withValues(alpha: 0.55)
                : Colors.transparent,
            width: 1.5,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: shoe.accentColor.withValues(alpha: 0.2),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
        ),
        child: LongPressDraggable<Sepatu>(
          data: shoe,
          onDragCompleted: () => onDrag(shoe),
          feedback: Material(
            color: Colors.transparent,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: shoe.accentColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: shoe.accentColor.withValues(alpha: 0.5),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: shoe.accentColor.withValues(alpha: 0.35),
                    blurRadius: 24,
                  ),
                ],
              ),
              child: Center(
                child: Image.asset(
                  "assets/${shoe.foto}",
                  width: 78,
                  height: 78,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          childWhenDragging: Opacity(opacity: 0.25, child: _cardContent()),
          child: _cardContent(),
        ),
      ),
    );
  }
}
