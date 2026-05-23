import 'package:flutter/material.dart';
import '../widgets/portfolio_helpers.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 120, vertical: 128),
      color: const Color(0xFF0A0A0A),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 768),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Titre
              Text.rich(
                TextSpan(children: [
                  whiteSpan('Travaillons ensemble ', 60),
                  greenSpan('.', 60),
                ]),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 22),
              const Text(
                'Vous avez un projet en tête ? Une idée à concrétiser ? Je suis disponible pour discuter de vos besoins et vous proposer des solutions sur-mesure. Envoyez-moi un message et lançons ensemble votre prochain succès numérique.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF888888),
                  fontSize: 18,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  height: 1.60,
                ),
              ),
              const SizedBox(height: 48),
              // Champs du formulaire
              formField('Nom complet', 'Votre nom'),
              const SizedBox(height: 24),
              formField('E-mail', 'votre@email.com'),
              const SizedBox(height: 24),
              // Champ message (textarea)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Message',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w600,
                      height: 1.50,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    height: 160,
                    padding: const EdgeInsets.all(16),
                    clipBehavior: Clip.antiAlias,
                    decoration: ShapeDecoration(
                      color: const Color(0xFF1A1A1A),
                      shape: RoundedRectangleBorder(
                        side: const BorderSide(
                            width: 1, color: Color(0xFF333333)),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        'Parlez-moi de votre projet...',
                        style: TextStyle(
                          color: Color(0x7FFFFFFF),
                          fontSize: 16,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          height: 1.50,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              // Bouton envoyer
              SizedBox(
                width: double.infinity,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 32, vertical: 16),
                  decoration: ShapeDecoration(
                    color: const Color(0xFF5BBD2F),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'Envoyer le message',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF0A0A0A),
                      fontSize: 18,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w600,
                      height: 1.50,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              // Liens sociaux
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 24,
                runSpacing: 12,
                children: [
                  contactLink(Icons.email_outlined, 'fassane348@gmail.com'),
                  contactLink(Icons.link, 'LinkedIn'),
                  contactLink(Icons.code, 'GitHub'),
                  contactLink(Icons.phone_outlined, 'WhatsApp'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
