import 'package:flutter/material.dart';

// ─── TEXT SPANS ──────────────────────────────────────────────────────────────

TextSpan whiteSpan(String text, double size) => TextSpan(
      text: text,
      style: TextStyle(
        color: Colors.white,
        fontSize: size,
        fontFamily: 'Syne',
        fontWeight: FontWeight.w700,
        height: 1,
        letterSpacing: size == 72 ? 1.44 : 0.96,
      ),
    );

TextSpan greenSpan(String text, double size) => TextSpan(
      text: text,
      style: TextStyle(
        color: const Color(0xFF5BBD2F),
        fontSize: size,
        fontFamily: 'Syne',
        fontWeight: FontWeight.w700,
        height: 1,
        letterSpacing: size == 72 ? 1.44 : 0.96,
      ),
    );

// ─── BOUTONS ─────────────────────────────────────────────────────────────────

// Le paramètre onPressed est optionnel (VoidCallback?).
// Si tu ne passes rien, le bouton s'affiche mais ne fait rien au clic.
// Exemple d'utilisation : greenButton('Voir mes projets', onPressed: () { ... })

Widget greenButton(String label, {VoidCallback? onPressed}) => GestureDetector(
      onTap: onPressed, // appelle la fonction quand on appuie
      child: Container(
        height: 54,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
        decoration: ShapeDecoration(
          color: const Color(0xFF5BBD2F),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(
            color: Color(0xFF0A0A0A),
            fontSize: 16,
            fontFamily: 'Inter',
            fontWeight: FontWeight.w600,
            height: 1.50,
          ),
        ),
      ),
    );

Widget outlineButton(String label, {VoidCallback? onPressed}) => GestureDetector(
      onTap: onPressed, // appelle la fonction quand on appuie
      child: Container(
        height: 54,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
        decoration: ShapeDecoration(
          shape: RoundedRectangleBorder(
            side: const BorderSide(width: 1, color: Colors.white),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontFamily: 'Inter',
            fontWeight: FontWeight.w600,
            height: 1.50,
          ),
        ),
      ),
    );

// ─── STAT ITEM ───────────────────────────────────────────────────────────────

Widget statItem(String value, String suffix, String label) => Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(TextSpan(children: [
          TextSpan(
            text: value,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.62),
              fontSize: 28.80,
              fontFamily: 'Syne',
              fontWeight: FontWeight.w600,
              height: 1,
              letterSpacing: -0.58,
            ),
          ),
          TextSpan(
            text: suffix,
            style: const TextStyle(
              color: Color(0xFF5CB85C),
              fontSize: 28.80,
              fontFamily: 'Syne',
              fontWeight: FontWeight.w600,
              height: 1,
              letterSpacing: -0.58,
            ),
          ),
        ])),
        const SizedBox(height: 3),
        Text(
          label,
          style: const TextStyle(
            color: Color(0x66F2EFE9),
            fontSize: 9.30,
            fontFamily: 'JetBrains Mono',
            fontWeight: FontWeight.w400,
            height: 1.65,
            letterSpacing: 1.50,
          ),
        ),
      ],
    );

// ─── TECH CARD ───────────────────────────────────────────────────────────────

Widget techCard(String title, List<String> items) => Container(
      padding: const EdgeInsets.all(24),
      decoration: ShapeDecoration(
        color: const Color(0xFF1A1A1A),
        shape: RoundedRectangleBorder(
          side: const BorderSide(width: 1, color: Color(0xFF333333)),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: ShapeDecoration(
                  color: const Color(0xFF5BBD2F),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(99),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w600,
                  height: 1.40,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...items.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  item,
                  style: const TextStyle(
                    color: Color(0xFF888888),
                    fontSize: 14,
                    fontFamily: 'JetBrains Mono',
                    fontWeight: FontWeight.w400,
                    height: 1.50,
                  ),
                ),
              )),
        ],
      ),
    );

// ─── PROJECT CARD ────────────────────────────────────────────────────────────

Widget projectCard(String title, String description, List<String> tags) =>
    Container(
      clipBehavior: Clip.antiAlias,
      decoration: ShapeDecoration(
        color: const Color(0xFF0A0A0A),
        shape: RoundedRectangleBorder(
          side: const BorderSide(width: 1, color: Color(0xFF262626)),
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 192,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  "https://images.unsplash.com/photo-1515879218367-8466d910aaa4?fm=jpg&q=60&w=3000&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8Y29kZXxlbnwwfHwwfHx8MA%3D%3D",
                  fit: BoxFit.cover,
                ),
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment(0.50, 1.00),
                      end: Alignment(0.50, 0.00),
                      colors: [Color(0xFF0A0A0A), Color(0x000A0A0A)],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFFF9F9F9),
                    fontSize: 20,
                    fontFamily: 'Syne',
                    fontWeight: FontWeight.w600,
                    height: 1.40,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: const TextStyle(
                    color: Color(0xFFA0A0A0),
                    fontSize: 14,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w400,
                    height: 1.43,
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: tags
                      .map((tag) => Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 4),
                            decoration: ShapeDecoration(
                              color: const Color(0x195CB85C),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(99),
                              ),
                            ),
                            child: Text(
                              tag,
                              style: const TextStyle(
                                color: Color(0xFF5CB85C),
                                fontSize: 12,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w400,
                                height: 1.33,
                              ),
                            ),
                          ))
                      .toList(),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Icon(Icons.open_in_new,
                        size: 16, color: Color(0xFFA0A0A0)),
                    const SizedBox(width: 8),
                    const Text(
                      'Démo en direct',
                      style: TextStyle(
                        color: Color(0xFFA0A0A0),
                        fontSize: 14,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w400,
                        height: 1.43,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Icon(Icons.code, size: 16, color: Color(0xFFA0A0A0)),
                    const SizedBox(width: 8),
                    const Text(
                      'Code',
                      style: TextStyle(
                        color: Color(0xFFA0A0A0),
                        fontSize: 14,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w400,
                        height: 1.43,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );

// ─── TIMELINE ITEM ───────────────────────────────────────────────────────────

Widget timelineItem(
  String period,
  String title,
  String institution,
  String description, {
  required bool isLast,
}) =>
    IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 16,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 16,
                  height: 14,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF5BBD2F),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(99),
                    ),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: const Color(0xFF333333),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    period,
                    style: const TextStyle(
                      color: Color(0xFF888888),
                      fontSize: 14,
                      fontFamily: 'JetBrains Mono',
                      fontWeight: FontWeight.w400,
                      height: 1.50,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontFamily: 'Syne',
                      fontWeight: FontWeight.w600,
                      height: 1.40,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    institution,
                    style: const TextStyle(
                      color: Color(0xFF888888),
                      fontSize: 16,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w400,
                      height: 1.50,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: const TextStyle(
                      color: Color(0xFF888888),
                      fontSize: 16,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w400,
                      height: 1.60,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );

// ─── CERT CARD ───────────────────────────────────────────────────────────────

Widget certCard(String title, String issuer, String meta) => Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: ShapeDecoration(
        color: const Color(0xFF1A1A1A),
        shape: RoundedRectangleBorder(
          side: const BorderSide(width: 1, color: Color(0xFF333333)),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Container(
              width: 8,
              height: 8,
              decoration: ShapeDecoration(
                color: const Color(0xFF5BBD2F),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontFamily: 'Syne',
                  fontWeight: FontWeight.w600,
                  height: 1.56,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                issuer,
                style: const TextStyle(
                  color: Color(0xFF888888),
                  fontSize: 14,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  height: 1.50,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                meta,
                style: const TextStyle(
                  color: Color(0xFF888888),
                  fontSize: 12,
                  fontFamily: 'JetBrains Mono',
                  fontWeight: FontWeight.w400,
                  height: 1.50,
                ),
              ),
            ],
          ),
        ],
      ),
    );

// ─── FORM FIELD ──────────────────────────────────────────────────────────────

Widget formField(String label, String placeholder) => Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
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
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          clipBehavior: Clip.antiAlias,
          decoration: ShapeDecoration(
            color: const Color(0xFF1A1A1A),
            shape: RoundedRectangleBorder(
              side: const BorderSide(width: 1, color: Color(0xFF333333)),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Text(
            placeholder,
            style: const TextStyle(
              color: Color(0x7FFFFFFF),
              fontSize: 16,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );

// ─── CONTACT LINK ────────────────────────────────────────────────────────────

Widget contactLink(IconData icon, String label) => Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(icon, size: 20, color: const Color(0xFF888888)),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF888888),
            fontSize: 16,
            fontFamily: 'Inter',
            fontWeight: FontWeight.w500,
            height: 1.50,
          ),
        ),
      ],
    );

  