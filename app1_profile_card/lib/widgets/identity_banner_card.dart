import 'package:flutter/material.dart';
import '../models/student_identity.dart';
import '../theme/nordic_theme.dart';

class IdentityBannerCard extends StatelessWidget {
  const IdentityBannerCard({super.key, required this.identity});

  final StudentIdentity identity;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? NordicColors.darkCard : NordicColors.lightCard;
    final borderColor =
        isDark ? NordicColors.darkBorder : NordicColors.lightBorder;
    final tint = isDark ? NordicColors.darkTint : NordicColors.lightTint;
    final muted = isDark ? NordicColors.darkMuted : NordicColors.lightMuted;
    final plum = isDark ? NordicColors.plumBright : NordicColors.plum;
    final mint = isDark ? NordicColors.mintBright : NordicColors.mint;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.bottomCenter,
            children: [
              // Aubergine top architectural band
              Container(
                height: 92,
                width: double.infinity,
                color: NordicColors.aubergine,
                child: CustomPaint(
                  painter: _ArcPatternPainter(),
                  child: const Padding(
                    padding: EdgeInsets.fromLTRB(18, 16, 18, 0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'TAU DIGITAL PASS',
                          style: TextStyle(
                            fontFamily: 'RobotoMono',
                            fontSize: 10.5,
                            letterSpacing: 1.0,
                            color: Color(0xFFD5CCE8),
                          ),
                        ),
                        Text(
                          'VERIFIED',
                          style: TextStyle(
                            fontFamily: 'RobotoMono',
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            color: NordicColors.mintBright,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: -36,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: cardColor,
                    shape: BoxShape.circle,
                    border: Border.all(color: borderColor, width: 1.5),
                  ),
                  child: CircleAvatar(
                    radius: 34,
                    backgroundColor: plum,
                    child: Text(
                      identity.initials,
                      style: const TextStyle(
                        fontFamily: 'Sora',
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 44),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
            child: Column(
              children: [
                Text(
                  identity.fullName,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: tint,
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(
                    identity.matricNumber,
                    style: TextStyle(
                      fontFamily: 'RobotoMono',
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: plum,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: tint.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      _StatCell(
                        label: 'Department',
                        value: identity.department,
                        color: muted,
                        flex: 5,
                      ),
                      _DividerLine(color: borderColor),
                      _StatCell(
                        label: 'Level',
                        value: identity.level,
                        color: muted,
                        highlight: mint,
                        flex: 3,
                      ),
                      _DividerLine(color: borderColor),
                      _StatCell(
                        label: 'Session',
                        value: identity.session,
                        color: muted,
                        mono: true,
                        flex: 3,
                      ),
                    ],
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

class _StatCell extends StatelessWidget {
  const _StatCell({
    required this.label,
    required this.value,
    required this.color,
    this.highlight,
    this.mono = false,
    this.flex = 1,
  });

  final String label;
  final String value;
  final Color color;
  final Color? highlight;
  final bool mono;
  final int flex;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Column(
          children: [
            Text(
              label,
              style: TextStyle(fontSize: 10.5, color: color),
            ),
            const SizedBox(height: 3),
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: mono ? 'RobotoMono' : 'Sora',
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: highlight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DividerLine extends StatelessWidget {
  const _DividerLine({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 26, color: color);
  }
}

class _ArcPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..color = NordicColors.plumBright.withValues(alpha: 0.24);

    canvas.drawCircle(Offset(size.width * 0.9, 12), 48, paint);
    canvas.drawCircle(Offset(size.width * 0.9, 12), 74, paint);
    canvas.drawCircle(Offset(size.width * 0.1, size.height), 42, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
