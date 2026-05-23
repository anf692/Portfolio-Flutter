import 'package:flutter/material.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 144, vertical: 128),
      color: Colors.white,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Colonne gauche : texte ──
          SizedBox(
            width: 553,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(TextSpan(children: [
                  const TextSpan(
                    text: 'À propos ',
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
                ])),
                const SizedBox(height: 22),
                const Text(
                  'Passionné par le développement web et mobile, je combine expertise technique et vision stratégique pour créer des solutions qui répondent aux vrais besoins utilisateurs. Formé à l\'Institut Supérieur d\'Enseignement Professionnel Amadou Trawaré (ISEP-AT) de Diamniadio en Analyse de Performance Digitale et actuellement en formation Développement Fullstack & IA chez Simplon Sénégal, j\'intègre les dernières technologies pour transformer des idées en produits concrets et performants.',
                  style: TextStyle(
                    color: Color(0xFF0A0A0A),
                    fontSize: 18,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w400,
                    height: 1.60,
                  ),
                ),
                const SizedBox(height: 22),
                const Text(
                  'Ma force ? Une approche pragmatique qui allie qualité du code, expérience utilisateur fluide et livraison dans les délais. Je ne construis pas juste des applications, je crée des expériences numériques qui génèrent de la valeur.',
                  style: TextStyle(
                    color: Color(0xFF0A0A0A),
                    fontSize: 18,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w400,
                    height: 1.60,
                  ),
                ),
                const SizedBox(height: 22),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24, vertical: 13),
                  decoration: ShapeDecoration(
                    color: const Color(0xFF5BBD2F),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Excellence technique · Impact métier · Livraison garantie',
                    style: TextStyle(
                      color: Color(0xFF0A0A0A),
                      fontSize: 16,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w600,
                      height: 1.50,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 64),
          // ── Colonne droite : photos ──
          Expanded(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // Photo principale
                Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF111114),
                    shape: RoundedRectangleBorder(
                      side: const BorderSide(
                        width: 1,
                        color: Color(0x14F2EFE9),
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Image.asset(
                    "assets/assane-2.jpg",
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: 692,
                  ),
                ),
                // Photo secondaire flottante
                Positioned(
                  right: -20,
                  bottom: -80,
                  child: Container(
                    width: 249,
                    clipBehavior: Clip.antiAlias,
                    decoration: ShapeDecoration(
                      color: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        side: const BorderSide(
                          width: 1,
                          color: Color(0x14F2EFE9),
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      shadows: const [
                        BoxShadow(
                          color: Color(0x7F000000),
                          blurRadius: 50,
                          offset: Offset(0, 20),
                        )
                      ],
                    ),
                    child: Image.asset(
                      "assets/assane-2.jpg",
                      fit: BoxFit.cover,
                      height: 358,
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

