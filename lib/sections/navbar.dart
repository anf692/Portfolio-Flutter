import 'package:flutter/material.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: 0,
          top: 0,
          right: 0,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 119),
            decoration: const ShapeDecoration(
              color: Color(0xFF0A0A0A),
              shape: RoundedRectangleBorder(
                side: BorderSide(width: 1, color: Color(0xFF1A1A1A)),
              ),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  /// LOGO
                  Container(
                    width: 215,
                    height: 45,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage("https://placehold.co/215x45"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  /// MENU
                  Row(
                    children: [
                      _navItem('À propos de'),
                      const SizedBox(width: 32),
                      _navItem('Stack'),
                      const SizedBox(width: 32),
                      _navItem('Réalisations'),
                      const SizedBox(width: 32),
                      _navItem('Formations'),
                      const SizedBox(width: 32),

                      /// BOUTON
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF5BBD2F),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          'Me contacter',
                          style: TextStyle(
                            color: Color(0xFF0A0A0A),
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _navItem(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 16,
      ),
    );
  }
}