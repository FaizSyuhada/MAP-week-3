import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/fighter.dart';
import '../theme/smash_theme.dart';

class RoutePanel extends StatelessWidget {
  final Fighter selectedFighter;

  const RoutePanel({super.key, required this.selectedFighter});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: SmashColors.routePanel,
      child: Row(
        children: [
          // Main route info area
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Route info bordered box
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: SmashColors.gold.withOpacity(0.6),
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(4),
                        color: const Color(0xFF120E28),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Header: "{Name} Route"
                          Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 5, horizontal: 8),
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color: SmashColors.gold.withOpacity(0.4),
                                  width: 1,
                                ),
                              ),
                            ),
                            child: Text(
                              '${selectedFighter.name.replaceAll('\n', ' ')} Route',
                              textAlign: TextAlign.center,
                              style: SmashTheme.tealLabelStyle(fontSize: 13),
                            ),
                          ),
                          // Subheader: route subtitle
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 4, horizontal: 8),
                            child: Text(
                              _getRouteSubtitle(selectedFighter.index),
                              textAlign: TextAlign.center,
                              style: GoogleFonts.rajdhani(
                                fontSize: 11,
                                fontStyle: FontStyle.italic,
                                color: SmashColors.goldScore,
                              ),
                            ),
                          ),
                          // Map preview area
                          Expanded(
                            child: Container(
                              margin: const EdgeInsets.fromLTRB(6, 0, 6, 6),
                              decoration: BoxDecoration(
                                color: SmashColors.mapBrown,
                                borderRadius: BorderRadius.circular(3),
                              ),
                              child: _MapPreview(fighter: selectedFighter),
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
          // Side buttons
          Padding(
            padding: const EdgeInsets.only(right: 6, top: 8, bottom: 8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _SideButton(
                  icon: Icons.person_add,
                  backgroundColor: Colors.orange.shade700,
                ),
                const SizedBox(height: 8),
                _SideButton(
                  icon: Icons.person,
                  backgroundColor: const Color(0xFF2A2A3A),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getRouteSubtitle(int index) {
    const subtitles = [
      'The Mushroom Kingdom Journey',
      'The King of the Jungle',
      'The Hero of Hyrule',
      'The Bounty Hunter\'s Path',
      'The Dark Warrior\'s Path',
      'The Egg Roll Adventure',
      'The Dream Land Quest',
      'The Arwing Ace',
      'The Electric Showdown',
      'The Green Thunder',
      'The PSI Power',
      'The Grand Prix Legend',
      'The Balloon Pop Dream',
      'The Princess\'s Journey',
      'The Daisy\'s Challenge',
      'The Koopa King\'s Rampage',
      'The Icy Climbers',
      'The Shadow Warrior',
      'The Wisdom of the Sages',
      'The Doctor\'s Orders',
      'The Baby Electric',
      'The Ace of the Sky',
      'The Shield of Altea',
      'The Future of Ylisse',
      'The Young Hero',
      'The King of Evil',
      'The Genetic Pokémon',
      'The Blazing Knight',
      'The Emblem Warrior',
      'The Flat World Fighter',
      'The Nightmare Knight',
      'The Angel\'s Path',
      'The Dark Angel\'s Path',
      'The Zero Mission',
      'The Garlic Power',
      'The Tactical Espionage',
      'The Radiant Hero',
      'The Teamwork of Courage',
      'The Kong Adventure',
      'The Mother\'s Journey',
      'The Blue Blur',
      'The Waddle Dee\'s King',
      'The Pikmin Commander',
      'The Fighting Aura',
      'The Robot\'s Revolution',
      'The Teamwork of Courage',
      'The Star Wolf',
      'The Village Life',
      'The Blue Bomber',
      'The Fitness Challenge',
      'The Galaxy Guardians',
      'The Fighting Spirit',
      'The Bonds of Water',
      'The Goddess\'s Path',
      'The Ghost Town',
      'The Emblem of Ylisse',
      'The Faced with Monado',
      'The Clown Car Chaos',
      'The Hunting Partnership',
      'The Hado Path',
      'The Blazing Punch',
      'The SOLDIER\'s Path',
      'The Dragon\'s Way',
      'The Witch\'s Dance',
      'The Inkling Way',
      'The Space Pirate King',
      'The Vampire Killer',
      'The Mirror of Fate',
      'The Kremling King',
      'The Nook Inc. Challenge',
      'The Heel Turn',
      'The Plant\'s Path',
      'The Phantom Thief\'s Heist',
      'The Bear & Bird Adventure',
    ];
    if (index >= 0 && index < subtitles.length) {
      return subtitles[index];
    }
    return 'The Classic Challenge';
  }
}

class _MapPreview extends StatelessWidget {
  final Fighter fighter;
  const _MapPreview({required this.fighter});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _MapPainter(seed: fighter.index),
      child: Center(
        child: Icon(
          Icons.map_outlined,
          color: Colors.white.withOpacity(0.08),
          size: 40,
        ),
      ),
    );
  }
}

class _MapPainter extends CustomPainter {
  final int seed;
  const _MapPainter({required this.seed});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF4A2A0A).withOpacity(0.6)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    // Draw a simple route path based on fighter index (deterministic)
    final path = Path();
    final steps = 6;
    final stepW = size.width / steps;
    final centerY = size.height / 2;
    final amplitude = size.height * 0.22;

    path.moveTo(4, centerY);
    for (int i = 0; i <= steps; i++) {
      final x = 4 + i * stepW;
      final y = centerY + amplitude * ((i + seed) % 3 == 0 ? -1 : (i + seed) % 3 == 1 ? 1 : 0);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    canvas.drawPath(path, paint);

    // Draw stage nodes along the path
    final nodePaint = Paint()
      ..color = SmashColors.goldScore.withOpacity(0.7)
      ..style = PaintingStyle.fill;

    for (int i = 0; i <= steps; i++) {
      final x = 4 + i * stepW;
      final y = centerY + amplitude * ((i + seed) % 3 == 0 ? -1 : (i + seed) % 3 == 1 ? 1 : 0);
      canvas.drawCircle(Offset(x, y), i == steps ? 5 : 3, nodePaint);
    }
  }

  @override
  bool shouldRepaint(_MapPainter oldDelegate) => oldDelegate.seed != seed;
}

class _SideButton extends StatelessWidget {
  final IconData icon;
  final Color backgroundColor;

  const _SideButton({required this.icon, required this.backgroundColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Icon(icon, color: Colors.white, size: 14),
    );
  }
}
