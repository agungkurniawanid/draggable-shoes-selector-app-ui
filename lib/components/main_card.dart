import 'package:draggable_shoes_selector_app/models/sandal.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MainCard extends StatefulWidget {
  final Sepatu? selectedShoe;
  final Function(Sepatu) onAccept;

  const MainCard({super.key, this.selectedShoe, required this.onAccept});

  @override
  State<MainCard> createState() => _MainCardState();
}

class _MainCardState extends State<MainCard> with TickerProviderStateMixin {
  late AnimationController _floatController;
  late AnimationController _glowController;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    )..repeat(reverse: true);
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _floatController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  String get _foto => widget.selectedShoe?.foto ?? "nike main.png";
  String get _nama => widget.selectedShoe?.nama ?? "Air Force 1";
  String get _harga => widget.selectedShoe?.harga ?? "Rp 1.499.000";
  Color get _accent =>
      widget.selectedShoe?.accentColor ?? const Color(0xFFFF5722);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hero display card
          AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOut,
            width: double.infinity,
            height: 280,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                color: _accent.withValues(alpha: 0.25),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: _accent.withValues(alpha: 0.18),
                  blurRadius: 35,
                  offset: const Offset(0, 12),
                  spreadRadius: 2,
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Animated glow circle
                  AnimatedBuilder(
                    animation: _glowController,
                    builder: (context, _) => Transform.scale(
                      scale: 0.85 + (_glowController.value * 0.15),
                      child: Container(
                        width: 210,
                        height: 210,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              _accent.withValues(alpha: 0.18),
                              _accent.withValues(alpha: 0.0),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  // NIKE watermark
                  Transform.rotate(
                    angle: -0.3,
                    child: Text(
                      "NIKE",
                      style: GoogleFonts.poppins(
                        color: Colors.black.withValues(alpha: 0.07),
                        fontSize: 130,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 18,
                      ),
                    ),
                  ),
                  // Floating DragTarget
                  AnimatedBuilder(
                    animation: _floatController,
                    builder: (context, child) => Transform.translate(
                      offset: Offset(0, -6 + (_floatController.value * 12)),
                      child: child,
                    ),
                    child: DragTarget<Sepatu>(
                      onWillAcceptWithDetails: (_) => true,
                      onAcceptWithDetails: (details) =>
                          widget.onAccept(details.data),
                      builder: (context, candidates, _) {
                        return AnimatedScale(
                          scale: candidates.isNotEmpty ? 1.08 : 1.0,
                          duration: const Duration(milliseconds: 200),
                          child: Image.asset(
                            "assets/$_foto",
                            width: 260,
                            height: 220,
                            fit: BoxFit.contain,
                          ),
                        );
                      },
                    ),
                  ),
                  // Drop hint
                  if (widget.selectedShoe == null)
                    Positioned(
                      bottom: 14,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.04),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.black12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.touch_app_rounded,
                              color: Colors.black38,
                              size: 13,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              "Drop shoe here to preview",
                              style: GoogleFonts.poppins(
                                color: Colors.black38,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Shoe info row
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Row(
              key: ValueKey(_nama),
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _nama,
                      style: GoogleFonts.poppins(
                        color: const Color(0xFF1A1A2E),
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      "Nike Original · Limited Edition",
                      style: GoogleFonts.poppins(
                        color: Colors.black45,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: _accent.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: _accent.withValues(alpha: 0.45)),
                  ),
                  child: Text(
                    _harga,
                    style: GoogleFonts.poppins(
                      color: _accent,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
