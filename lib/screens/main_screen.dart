import 'package:draggable_shoes_selector_app/components/appbar.dart';
import 'package:draggable_shoes_selector_app/components/card.dart';
import 'package:draggable_shoes_selector_app/components/main_card.dart';
import 'package:draggable_shoes_selector_app/models/sandal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  Sepatu? selectedShoe;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarDividerColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F5FA),
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const MyAppBar(),
              Expanded(
                child: MainCard(
                  selectedShoe: selectedShoe,
                  onAccept: (shoe) => setState(() => selectedShoe = shoe),
                ),
              ),
              const SizedBox(height: 4),
              CardSaya(
                selectedShoe: selectedShoe,
                onDrag: (shoe) => setState(() => selectedShoe = shoe),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
