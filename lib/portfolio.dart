import 'package:flutter/material.dart';

// ── Import de chaque section ──────────────────────────────────────────────────
import 'sections/hero_section.dart';
import 'sections/about_section.dart';
import 'sections/stack_section.dart';
import 'sections/project_section.dart';
import 'sections/formations_section.dart';
import 'sections/clients_section.dart';
import 'sections/contact_section.dart';
import 'sections/footer_section.dart';

class Portfolio extends StatefulWidget {
  const Portfolio({super.key});

  @override
  State<Portfolio> createState() => _PortfolioState();
}

class _PortfolioState extends State<Portfolio> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ─── NAVBAR ─────────────────────────────────────────────────────────
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 119),
          decoration: ShapeDecoration(
            color: const Color(0xFF0A0A0A),
            shape: RoundedRectangleBorder(
              side: const BorderSide(width: 1, color: Color(0xFF1A1A1A)),
            ),
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Logo
                Container(
                  width: 215,
                  height: 45,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("assets/logo.png"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // Liens de navigation
                Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _navItem('À propos de', onPressed: () {}),
                    const SizedBox(width: 32),
                    _navItem('Stack', onPressed: () {}),
                    const SizedBox(width: 32),
                    _navItem('Réalisations', onPressed: () {}),
                    const SizedBox(width: 32),
                    _navItem('Formations', onPressed: () {}),
                    const SizedBox(width: 32),
                    // Bouton contact
                    GestureDetector(
                      onTap: () {},
                      child: MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 10),
                          decoration: ShapeDecoration(
                            color: const Color(0xFF5BBD2F),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'Me contacter',
                            style: TextStyle(
                              color: Color(0xFF0A0A0A),
                              fontSize: 16,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w600,
                              height: 1.50,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        // ─── SECTIONS ────────────────────────────────────────────────────────
        const HeroSection(),
        const AboutSection(),
        const StackSection(),
        const ProjectsSection(),
        const FormationsSection(),
        const ClientsSection(),
        const ContactSection(),
        const FooterSection(),
      ],
    );
  }

  // ─── HELPER NAVBAR ────────────────────────────────────────────────────────
  // onPressed est optionnel. Passe la fonction de navigation quand tu en as besoin.
  // Exemple : _navItem('Stack', onPressed: () { scrollController.jumpTo(...); })
  Widget _navItem(String label, {VoidCallback? onPressed}) => GestureDetector(
        onTap: onPressed,
        child: MouseRegion(
          // Le curseur devient une main au survol, comme un vrai lien web
          cursor: SystemMouseCursors.click,
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w500,
              height: 1.50,
            ),
          ),
        ),
      );
}
