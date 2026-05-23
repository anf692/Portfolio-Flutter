import 'package:flutter/material.dart';
import '../widgets/portfolio_helpers.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 120, bottom: 128),
      decoration: const BoxDecoration(color: Color(0xFF0A0A0A)),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1200),
          padding: const EdgeInsets.only(top: 53, left: 9),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Colonne gauche : texte ──
              SizedBox(
                width: 683,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Titre principal
                    Text.rich(
                      TextSpan(children: [
                        whiteSpan('Je transforme ', 72),
                        greenSpan('les', 72),
                        whiteSpan(' ', 72),
                        greenSpan('idées', 72),
                        whiteSpan(' en réalité', 72),
                        greenSpan('.', 72),
                      ]),
                    ),
                    const SizedBox(height: 24),
                    // Sous-titre
                    const Text(
                      'Développeur Fullstack & Intégration IA basé au Sénégal, spécialisé dans la création d\'applications web et mobiles modernes et intelligentes. React · Next.js · Flutter · Django · FastAPI · OpenAI · Gemini · LangChain · PostgreSQL · Docker · Git',
                      style: TextStyle(
                        color: Color(0xFF888888),
                        fontSize: 20,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w400,
                        height: 1.60,
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Boutons
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        greenButton('Voir mes projets'),
                        const SizedBox(width: 16),
                        outlineButton('Télécharger mon CV'),
                      ],
                    ),
                    const SizedBox(height: 32),
                    // Stats
                    Container(
                      decoration: const ShapeDecoration(
                        shape: RoundedRectangleBorder(
                          side: BorderSide(
                            width: 1,
                            color: Color.fromARGB(19, 0, 0, 0),
                          ),
                        ),
                      ),
                      padding: const EdgeInsets.only(top: 32),
                      child: Row(
                        children: [
                          statItem('05', '+', 'PROJETS MAJEURS'),
                          const SizedBox(width: 32),
                          statItem('02', '+', 'ANS D\'EXPÉRIENCE'),
                          const SizedBox(width: 32),
                          statItem('100', '%', 'DÉVOUEMENT'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 38),
              // ── Colonne droite : photo ──
              Expanded(
                child: SizedBox(
                  height: 575,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // Photo principale
                      Positioned.fill(
                        child: Container(
                          clipBehavior: Clip.antiAlias,
                          decoration: ShapeDecoration(
                            color: const Color(0xFF111114),
                            shape: RoundedRectangleBorder(
                              side: const BorderSide(
                                width: 1,
                                color: Color(0x14F2EFE9),
                              ),
                              borderRadius: BorderRadius.circular(22),
                            ),
                            shadows: const [
                              BoxShadow(
                                color: Color(0x72000000),
                                blurRadius: 70,
                                offset: Offset(0, 30),
                              )
                            ],
                          ),
                          child: Image.asset(
                            "assets/Assane.png",
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      // Badge "Disponible"
                      Positioned(
                        right: 0,
                        bottom: 40,
                        child: Container(
                          width: 219,
                          height: 36,
                          decoration: ShapeDecoration(
                            color: const Color(0xD80A0A0B),
                            shape: RoundedRectangleBorder(
                              side: const BorderSide(
                                width: 1,
                                color: Color(0x28F2EFE9),
                              ),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            shadows: const [
                              BoxShadow(
                                color: Color(0x66000000),
                                blurRadius: 30,
                                offset: Offset(0, 10),
                              )
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 7,
                                height: 7,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF4ADE80),
                                  borderRadius: BorderRadius.circular(4),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Color(0x334ADE80),
                                      blurRadius: 0,
                                      spreadRadius: 3,
                                    )
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                'Disponible pour projets',
                                style: TextStyle(
                                  color: Color(0xFFF2EFE9),
                                  fontSize: 9.30,
                                  fontFamily: 'JetBrains Mono',
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: 1.80,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Badge nom
                      Positioned(
                        left: -13,
                        top: 35,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 15, vertical: 8),
                          decoration: ShapeDecoration(
                            color: const Color(0xD80A0A0B),
                            shape: RoundedRectangleBorder(
                              side: const BorderSide(
                                width: 2,
                                color: Color(0xFF5CB85C),
                              ),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            shadows: const [
                              BoxShadow(
                                color: Color(0x66000000),
                                blurRadius: 30,
                                offset: Offset(0, 10),
                              )
                            ],
                          ),
                          child: Text(
                            'Assane N. FALL',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.62),
                              fontSize: 10.40,
                              fontFamily: 'JetBrains Mono',
                              fontWeight: FontWeight.w500,
                              letterSpacing: 1.80,
                            ),
                          ),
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
    );
  }
}

