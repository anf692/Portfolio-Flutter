import 'package:flutter/material.dart';
import '../widgets/portfolio_helpers.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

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
                text: 'Réalisations ',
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
          const SizedBox(height: 16),
          const Text(
            'Projets récents qui illustrent mon expertise technique',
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
          // Rangée 1
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: projectCard(
                  'Tableau de Bord Analytics IA',
                  'Plateforme d\'analyse en temps réel avec prédictions machine learning et visualisation de données',
                  ['React', 'Python', 'TensorFlow', 'FastAPI'],
                ),
              ),
              const SizedBox(width: 32),
              Expanded(
                child: projectCard(
                  'Application mobile e-commerce',
                  'Application mobile multiplateforme avec fonctionnalités avancées et UX fluide',
                  ['Flutter', 'Firebase', 'Stripe', 'API REST'],
                ),
              ),
              const SizedBox(width: 32),
              Expanded(
                child: projectCard(
                  'Système d\'Automatisation Intelligent',
                  'Plateforme d\'automatisation IoT avec prise de décision basée sur l\'IA',
                  ['Next.js', 'Django', 'PostgreSQL', 'Docker'],
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          // Rangée 2
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: projectCard(
                  'Plateforme Chatbot LLM',
                  'Plateforme d\'IA conversationnelle alimentée par des modèles de langage avancé',
                  ['React', 'OpenAI', 'Python', 'AWS'],
                ),
              ),
              const SizedBox(width: 32),
              Expanded(
                child: projectCard(
                  'Gestion de projet SaaS',
                  'Outil de gestion de projet collaboratif avec mises à jour en temps réel',
                  ['Next.js', 'Django', 'WebSocket', 'Redis'],
                ),
              ),
              const SizedBox(width: 32),
              Expanded(
                child: projectCard(
                  'Application Vision par Ordinateur',
                  'Application de reconnaissance et de traitement d\'images avec deep learning',
                  ['Python', 'PyTorch', 'Flask', 'OpenCV'],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}



