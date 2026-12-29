import 'package:flutter/material.dart';

import '../theme.dart';

/// One thing the player can do today.
class GameAction {
  const GameAction({
    required this.title,
    required this.detail,
    required this.icon,
    required this.color,
    required this.onTap,
  });
  final String title, detail;
  final IconData icon;
  final Color color;

  /// Null when it cannot be done now.
  final VoidCallback? onTap;
}

/// Chunky game buttons, two abreast where there is room.
class ActionGrid extends StatelessWidget {
  const ActionGrid(this.actions, {super.key});
  final List<GameAction> actions;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final columns = box.maxWidth >= 700
          ? 3
          : box.maxWidth >= 330
          ? 2
          : 1;
      final width = (box.maxWidth - (columns - 1) * 10) / columns;
      return Wrap(
        spacing: 10,
        runSpacing: 14,
        children: [
          for (final action in actions)
            SizedBox(width: width, child: _Tile(action)),
        ],
      );
    },
  );
}

class _Tile extends StatelessWidget {
  const _Tile(this.action);
  final GameAction action;

  @override
  Widget build(BuildContext context) {
    final open = action.onTap != null;
    final color = open ? action.color : const Color(0xff56667a);
    return Semantics(
      button: true,
      enabled: open,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: action.onTap,
          child: Ink(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color.lerp(panel, color, .34)!, panelDark],
              ),
              border: Border.all(color: color.withValues(alpha: .55)),
              // A solid lower lip makes it read as pressable.
              boxShadow: [
                BoxShadow(color: color, offset: Offset(0, open ? 4 : 1)),
              ],
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 112),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 19,
                    backgroundColor: color,
                    child: Icon(action.icon, color: panelDark, size: 23),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    action.title,
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                      color: open ? Colors.white : muted,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    action.detail,
                    style: const TextStyle(fontSize: 11.5, color: muted),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
