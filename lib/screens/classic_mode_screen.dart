import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/fighters_data.dart';
import '../theme/smash_theme.dart';
import '../widgets/character_grid.dart';
import '../widgets/player_info_panel.dart';
import '../widgets/route_panel.dart';
import '../widgets/score_panel.dart';

class ClassicModeScreen extends StatefulWidget {
  const ClassicModeScreen({super.key});

  @override
  State<ClassicModeScreen> createState() => _ClassicModeScreenState();
}

class _ClassicModeScreenState extends State<ClassicModeScreen> {
  int _selectedIndex = kDefaultSelectedIndex;

  void _onCharacterSelected(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final selectedFighter = kFighters[_selectedIndex];

    return Scaffold(
      backgroundColor: SmashColors.navyDark,
      body: SafeArea(
        child: Column(
          children: [
            // ── TOP SECTION (62%) ──────────────────────────────────
            Expanded(
              flex: 62,
              child: Column(
                children: [
                  _HeaderBar(),
                  Expanded(
                    child: CharacterGrid(
                      fighters: kFighters,
                      selectedIndex: _selectedIndex,
                      onSelect: _onCharacterSelected,
                    ),
                  ),
                ],
              ),
            ),
            // ── BOTTOM SECTION (38%) ───────────────────────────────
            Expanded(
              flex: 38,
              child: Container(
                color: SmashColors.navyDeep,
                child: Row(
                  children: [
                    // Panel 1: Character display (~25%)
                    Expanded(
                      flex: 25,
                      child: PlayerInfoPanel(selectedFighter: selectedFighter),
                    ),
                    // Panel 2: Route info (~28%)
                    Expanded(
                      flex: 28,
                      child: RoutePanel(selectedFighter: selectedFighter),
                    ),
                    // Panel 3: Score (~47%)
                    const Expanded(
                      flex: 47,
                      child: ScorePanel(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeaderBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      color: SmashColors.navyMid,
      child: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  // Back button
                  _BackButton(),
                  // "Classic Mode" title (centered)
                  Expanded(
                    child: Center(
                      child: Text(
                        'Classic Mode',
                        style: GoogleFonts.rajdhani(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                  ),
                  // Spacer to balance back button
                  const SizedBox(width: 40),
                ],
              ),
            ),
          ),
          // Gold separator line
          Container(
            height: 2,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  SmashColors.gold,
                  SmashColors.goldBright,
                  SmashColors.gold,
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.35),
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: const Icon(
        Icons.arrow_back,
        color: Colors.white,
        size: 18,
      ),
    );
  }
}
