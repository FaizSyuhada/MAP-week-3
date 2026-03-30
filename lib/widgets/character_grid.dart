import 'package:flutter/material.dart';
import '../models/fighter.dart';
import '../theme/smash_theme.dart';
import 'character_cell.dart';

class CharacterGrid extends StatelessWidget {
  final List<Fighter> fighters;
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  const CharacterGrid({
    super.key,
    required this.fighters,
    required this.selectedIndex,
    required this.onSelect,
  });

  static const int _crossAxisCount = 13;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.center,
          radius: 0.85,
          colors: [
            Color(0xFF162055),
            SmashColors.navyDark,
          ],
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final availableWidth = constraints.maxWidth;
          final availableHeight = constraints.maxHeight;
          const spacing = 2.0;
          const padding = 8.0;

          final cellWidth =
              (availableWidth - padding * 2 - spacing * (_crossAxisCount - 1)) /
                  _crossAxisCount;

          final numRows = (fighters.length / _crossAxisCount).ceil();
          final cellHeight =
              (availableHeight - padding * 2 - spacing * (numRows - 1)) /
                  numRows;

          final cellSize = cellWidth < cellHeight ? cellWidth : cellHeight;
          final aspectRatio = (cellWidth / cellHeight).clamp(0.7, 1.4);

          return GridView.builder(
            padding: const EdgeInsets.all(padding),
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: _crossAxisCount,
              mainAxisSpacing: spacing,
              crossAxisSpacing: spacing,
              childAspectRatio: aspectRatio,
            ),
            itemCount: fighters.length,
            itemBuilder: (context, index) => CharacterCell(
              key: ValueKey(fighters[index].index),
              fighter: fighters[index],
              isSelected: index == selectedIndex,
              onTap: () => onSelect(index),
              cellSize: cellSize,
            ),
          );
        },
      ),
    );
  }
}
