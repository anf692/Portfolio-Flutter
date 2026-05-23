import 'package:flutter/material.dart';
import '../widgets/portfolio_helpers.dart';

class FormationsSection extends StatelessWidget {
  const FormationsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 120, vertical: 128),
      color: const Color(0xFF0A0A0A),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Titre
          Text.rich(
            TextSpan(children: [
              whiteSpan('Formations et certifications ', 48),
              greenSpan('.', 48),
            ]),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          const Text(
            'Apprentissage continu et développement professionnel',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF888888),
              fontSize: 18,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w400,
              height: 1.56,
            ),
          ),
          const SizedBox(height: 64),
          // Contenu
          Container(
            constraints: const BoxConstraints(maxWidth: 768),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Éducation
                const Text(
                  'Éducation',
                  style: TextStyle(
                    color: Color(0xFF5BBD2F),
                    fontSize: 24,
                    fontFamily: 'Syne',
                    fontWeight: FontWeight.w600,
                    height: 1.33,
                  ),
                ),
                const SizedBox(height: 32),
                timelineItem(
                  'En cours · 2025-2026',
                  'Développement Fullstack & IA',
                  'Simplon Sénégal',
                  'Formation intensive en développement web, mobile et intégration d\'IA. Stack moderne : React, Next.js, Flutter, Django, FastAPI, APIs IA (OpenAI, Gemini), DevOps.',
                  isLast: false,
                ),
                timelineItem(
                  '2024-2025',
                  'Technicien Supérieur en Analyse de Performance Digitale',
                  'ISEP-AT (Institut Supérieur d\'Enseignement Professionnel Amadou Trawaré)',
                  'Analyse de données, développement web et mobile, stratégies digitales, intelligence artificielle et automatisation, community manager.',
                  isLast: true,
                ),
                const SizedBox(height: 48),
                // Certifications
                const Text(
                  'Certifications',
                  style: TextStyle(
                    color: Color(0xFF5BBD2F),
                    fontSize: 24,
                    fontFamily: 'Syne',
                    fontWeight: FontWeight.w600,
                    height: 1.33,
                  ),
                ),
                const SizedBox(height: 32),
                certCard('Conception Web Responsive', 'freeCodeCamp',
                    '300 heures · 2024'),
                const SizedBox(height: 16),
                certCard('Algorithmes JavaScript', 'freeCodeCamp',
                    '300 heures · 2024'),
                const SizedBox(height: 16),
                certCard('Google Analytics', 'Google Skillshop',
                    'Certification · 2024'),
                const SizedBox(height: 16),
                certCard('Git et GitHub', 'OpenClassrooms',
                    'Certification · 2024'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

