import 'package:flutter/material.dart';

class ClientsSection extends StatelessWidget {
  const ClientsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 120, vertical: 128),
      color: Colors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Titre
          Text.rich(
            TextSpan(children: [
              const TextSpan(
                text: 'Ils m\'ont fait confiance ',
                style: TextStyle(
                  color: Color(0xFF0A0A0A),
                  fontSize: 48,
                  fontFamily: 'Syne',
                  fontWeight: FontWeight.w700,
                  height: 1,
                  letterSpacing: 0.96,
                ),
              ),
              const TextSpan(
                text: '.',
                style: TextStyle(
                  color: Color(0xFF5BBD2F),
                  fontSize: 48,
                  fontFamily: 'Syne',
                  fontWeight: FontWeight.w700,
                  height: 1,
                  letterSpacing: 0.96,
                ),
              ),
            ]),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 64),
          // Grille de logos
          Wrap(
            spacing: 16,
            runSpacing: 16,
            alignment: WrapAlignment.center,
            children: List.generate(
              8,
              (i) => Container(
                width: 180,
                height: 96,
                decoration: ShapeDecoration(
                  color: const Color(0xFFF5F5F5),
                  shape: RoundedRectangleBorder(
                    side: const BorderSide(
                        width: 1, color: Color(0xFFE0E0E0)),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  'Logo ${i + 1}',
                  style: const TextStyle(
                    color: Color(0xFF888888),
                    fontSize: 14,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

