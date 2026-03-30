import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/fighter.dart';
import '../theme/smash_theme.dart';

class PlayerInfoPanel extends StatelessWidget {
  final Fighter selectedFighter;

  const PlayerInfoPanel({super.key, required this.selectedFighter});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [SmashColors.hotPink, SmashColors.deepPurple],
        ),
      ),
      child: Stack(
        children: [
          // Character portrait (large, centered, slightly bottom-shifted)
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 60),
              child: _CharacterPortrait(fighter: selectedFighter),
            ),
          ),
          // Bottom overlay with name, player label, battery, P1 badge
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _BottomOverlay(fighter: selectedFighter),
          ),
        ],
      ),
    );
  }
}

class _CharacterPortrait extends StatelessWidget {
  final Fighter fighter;
  const _CharacterPortrait({required this.fighter});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Colored placeholder background
          Container(
            width: 110,
            height: 130,
            decoration: BoxDecoration(
              color: fighter.color.withOpacity(0.4),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              fighter.icon,
              size: 72,
              color: Colors.white.withOpacity(0.3),
            ),
          ),
          // Network image overlay
          SizedBox(
            width: 110,
            height: 130,
            child: Image.network(
              fighter.thumbnailUrl,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => const SizedBox.shrink(),
              loadingBuilder: (_, child, progress) {
                if (progress == null) return child;
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomOverlay extends StatelessWidget {
  final Fighter fighter;
  const _BottomOverlay({required this.fighter});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 4, 8, 6),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.transparent,
            Colors.black.withOpacity(0.6),
          ],
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Character name with outline shadow
          Text(
            fighter.name.replaceAll('\n', ' '),
            style: GoogleFonts.rajdhani(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              fontStyle: FontStyle.italic,
              color: Colors.white,
              shadows: const [
                Shadow(offset: Offset(2, 2), blurRadius: 0, color: Colors.black),
                Shadow(offset: Offset(-1, -1), blurRadius: 0, color: Colors.black),
                Shadow(offset: Offset(2, -1), blurRadius: 0, color: Colors.black),
                Shadow(offset: Offset(-1, 2), blurRadius: 0, color: Colors.black),
              ],
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          // Player label + P1 badge row
          Row(
            children: [
              // "Player 1" label
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5C6D0),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  'Player 1',
                  style: GoogleFonts.rajdhani(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF2A0A1A),
                  ),
                ),
              ),
              const Spacer(),
              // Battery icon
              const Icon(Icons.battery_alert, color: Colors.red, size: 16),
              const SizedBox(width: 6),
              // P1 red badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: SmashColors.redBadge,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  'P1',
                  style: GoogleFonts.rajdhani(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
