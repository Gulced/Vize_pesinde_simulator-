import 'package:flutter/material.dart';

import '../doodle_icon.dart';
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
  final Doodle icon;
  final Color color;

  /// Null when it cannot be done now.
  final VoidCallback? onTap;
}

/// Cut-out cards, two abreast where there is room.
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
      final width = (box.maxWidth - (columns - 1) * 12) / columns;
      return Wrap(
        spacing: 12,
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
    return Semantics(
      button: true,
      enabled: open,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: action.onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: card(open ? action.color : panelDark, by: open ? 4 : 1),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 112),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DoodleIcon(action.icon, size: 38, fill: open ? panel : null),
                const SizedBox(height: 8),
                Text(
                  action.title,
                  style: TextStyle(
                    fontFamily: displayFont,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: open ? ink : muted,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  action.detail,
                  style: TextStyle(fontSize: 11.5, color: open ? ink : muted),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
