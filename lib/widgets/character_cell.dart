import 'package:flutter/material.dart';
import '../models/fighter.dart';
import '../theme/smash_theme.dart';

class CharacterCell extends StatefulWidget {
  final Fighter fighter;
  final bool isSelected;
  final VoidCallback onTap;
  final double cellSize;

  const CharacterCell({
    super.key,
    required this.fighter,
    required this.isSelected,
    required this.onTap,
    required this.cellSize,
  });

  @override
  State<CharacterCell> createState() => _CharacterCellState();
}

class _CharacterCellState extends State<CharacterCell>
    with SingleTickerProviderStateMixin {
  bool _isHovered = false;
  late AnimationController _animController;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _scaleAnim = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.08), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 1.08, end: 1.0), weight: 50),
    ]).animate(_animController);
  }

  @override
  void didUpdateWidget(CharacterCell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isSelected && !oldWidget.isSelected) {
      _animController.forward(from: 0.0);
    }
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  Color get _borderColor {
    if (widget.isSelected) return SmashColors.goldBright;
    if (_isHovered) return SmashColors.teal;
    return SmashColors.gold.withOpacity(0.7);
  }

  double get _borderWidth => widget.isSelected ? 2.5 : 1.5;

  @override
  Widget build(BuildContext context) {
    final nameStyle = SmashColors.characterNameStyle(
      fontSize: (widget.cellSize * 0.13).clamp(7.0, 11.0),
    );

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedBuilder(
          animation: _scaleAnim,
          builder: (context, child) => Transform.scale(
            scale: _scaleAnim.value,
            child: child,
          ),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 100),
            decoration: BoxDecoration(
              border: Border.all(color: _borderColor, width: _borderWidth),
              borderRadius: BorderRadius.circular(4),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  SmashColors.goldBright.withOpacity(0.85),
                  SmashColors.goldDark.withOpacity(0.9),
                ],
              ),
            ),
            child: Stack(
              children: [
                // Character portrait background (placeholder color)
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(2),
                    child: Container(
                      color: widget.fighter.color.withOpacity(0.6),
                      child: Center(
                        child: Icon(
                          widget.fighter.icon,
                          color: Colors.white.withOpacity(0.25),
                          size: widget.cellSize * 0.35,
                        ),
                      ),
                    ),
                  ),
                ),
                // Network image (with fallback)
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(2),
                    child: Image.network(
                      widget.fighter.thumbnailUrl,
                      fit: BoxFit.cover,
                      cacheWidth: 128,
                      cacheHeight: 128,
                      errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                      loadingBuilder: (_, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return const SizedBox.shrink();
                      },
                    ),
                  ),
                ),
                // Character name at bottom
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 1, vertical: 1),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.75),
                        ],
                      ),
                    ),
                    child: Text(
                      widget.fighter.name.toUpperCase(),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: nameStyle,
                    ),
                  ),
                ),
                // P1 badge (selected indicator)
                if (widget.isSelected)
                  Positioned(
                    top: 2,
                    right: 2,
                    child: Container(
                      width: 22,
                      height: 22,
                      decoration: const BoxDecoration(
                        color: SmashColors.redBadge,
                        shape: BoxShape.circle,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'P',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: widget.cellSize * 0.12,
                              fontWeight: FontWeight.bold,
                              height: 1.0,
                            ),
                          ),
                          Text(
                            '1',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: widget.cellSize * 0.10,
                              fontWeight: FontWeight.bold,
                              height: 1.0,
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
      ),
    );
  }
}
