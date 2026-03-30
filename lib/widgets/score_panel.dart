import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/smash_theme.dart';

class ScorePanel extends StatelessWidget {
  const ScorePanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: SmashColors.slatePanel,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Row 1: Current player's high score
          _ScoreRow1(),
          const _Divider(),
          // Row 2: No.1 High Score
          _ScoreRow2(),
          const _Divider(),
          // Row 3: Total High Score (All Fighters)
          _ScoreRow3(),
          const Spacer(),
          // Bottom-right timestamp
          Align(
            alignment: Alignment.bottomRight,
            child: Text(
              '22/04/2020 12:00',
              style: GoogleFonts.rajdhani(
                fontSize: 10,
                color: Colors.white38,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Container(
        height: 1,
        color: SmashColors.dividerColor,
      ),
    );
  }
}

class _ScoreRow1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Label
        Text(
          'High Score',
          style: GoogleFonts.rajdhani(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const Spacer(),
        // Empty score box
        Container(
          width: 70,
          height: 28,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          '---',
          style: GoogleFonts.rajdhani(
            fontSize: 14,
            color: Colors.white38,
          ),
        ),
      ],
    );
  }
}

class _ScoreRow2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Crown + rank label + character portrait
        const Icon(Icons.emoji_events, color: Color(0xFFFFD700), size: 18),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'No.1',
              style: GoogleFonts.rajdhani(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              'High Score',
              style: GoogleFonts.rajdhani(
                fontSize: 11,
                color: Colors.white70,
              ),
            ),
          ],
        ),
        const SizedBox(width: 8),
        // Mega Man placeholder circle
        Container(
          width: 28,
          height: 28,
          decoration: const BoxDecoration(
            color: Color(0xFF1565C0),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              'MM',
              style: GoogleFonts.rajdhani(
                fontSize: 8,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
        const Spacer(),
        // Score values
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '1,541,761',
              style: GoogleFonts.rajdhani(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'GSP  ',
                  style: GoogleFonts.rajdhani(
                    fontSize: 11,
                    color: Colors.white54,
                  ),
                ),
                Text(
                  '6,801,073',
                  style: GoogleFonts.rajdhani(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class _ScoreRow3 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Label
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Total High Score',
              style: GoogleFonts.rajdhani(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              '(All Fighters)',
              style: GoogleFonts.rajdhani(
                fontSize: 12,
                color: Colors.white70,
              ),
            ),
          ],
        ),
        const Spacer(),
        // Score values
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '10,696,210',
              style: GoogleFonts.rajdhani(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'GSP  ',
                  style: GoogleFonts.rajdhani(
                    fontSize: 11,
                    color: Colors.white54,
                  ),
                ),
                Text(
                  '6,138,968',
                  style: GoogleFonts.rajdhani(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
