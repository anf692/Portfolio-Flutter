import 'package:flutter/material.dart';
import '../widgets/portfolio_helpers.dart';

class StackSection extends StatelessWidget {
  const StackSection({super.key});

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
              whiteSpan('Stack technique ', 48),
              greenSpan('.', 48),
            ]),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          const Text(
            'Technologies et outils que j\'utilise au quotidien',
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
          // Grille des cartes technos
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: techCard('Frontend', [
                  'React',
                  'Next.js',
                  'Flutter',
                  'Tailwind CSS',
                  'TypeScript',
                ]),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: techCard('Backend', [
                  'Django',
                  'FastAPI',
                  'Node.js',
                  'PostgreSQL',
                  'Firebase',
                ]),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: techCard('IA et API', [
                  'API OpenAI',
                  'API Gemini',
                  'LangChain',
                  'Whisper',
                  'API REST',
                ]),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: techCard('DevOps et outils', [
                  'Docker',
                  'Git',
                  'GitHub',
                  'Figma',
                  'Vercel',
                ]),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

