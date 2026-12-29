import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import 'theme.dart';

/// The app's mark and name, as they sit in the header.
class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key});

  @override
  Widget build(BuildContext context) {
    final words = AppLocalizations.of(context)!.title.split(' ');
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset(
            'assets/icon/app_icon.png',
            width: 40,
            height: 40,
            excludeFromSemantics: true,
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text.rich(
            // One word to a line.
            TextSpan(
              children: [
                TextSpan(text: '${words.first}\n'),
                TextSpan(
                  text: words.skip(1).join('\n'),
                  style: const TextStyle(color: burgundy),
                ),
              ],
            ),
            maxLines: 3,
            semanticsLabel: words.join(' '),
            textScaler: TextScaler.noScaling,
            style: const TextStyle(
              fontFamily: displayFont,
              fontWeight: FontWeight.w700,
              fontSize: 15,
              height: 1.05,
              color: ink,
            ),
          ),
        ),
      ],
    );
  }
}
