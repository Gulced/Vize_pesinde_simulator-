import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import 'theme.dart';

/// The opening page: the passport, the name and the fiction notice, which
/// stays until the player accepts it.
class Splash extends StatefulWidget {
  const Splash({super.key, required this.onDone});
  final VoidCallback onDone;

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final still = MediaQuery.disableAnimationsOf(context);
    return Material(
      color: coral,
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: still ? 1 : 0, end: 1),
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeOutBack,
              builder: (context, t, child) => Transform.translate(
                offset: Offset(0, 40 * (1 - t)),
                child: Opacity(opacity: t.clamp(0, 1), child: child),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 128,
                    height: 128,
                    decoration: card(coral, radius: 36, by: 6),
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset(
                      'assets/icon/app_icon.png',
                      excludeFromSemantics: true,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    l.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: displayFont,
                      fontWeight: FontWeight.w700,
                      fontSize: 34,
                      color: ink,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    constraints: const BoxConstraints(maxWidth: 420),
                    padding: const EdgeInsets.all(16),
                    decoration: card(panel, radius: 14, by: 3),
                    // Both languages: the switch is not reachable yet.
                    child: Column(
                      children: [
                        for (final language in ['tr', 'en'])
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Text(
                              lookupAppLocalizations(Locale(language))
                                  .fictionNotice,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: language == l.localeName ? ink : muted,
                                fontSize: language == l.localeName ? 16 : 13,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: widget.onDone,
                    child: Text(l.fictionAccept),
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
