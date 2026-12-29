import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import 'theme.dart';

/// How to play, what the game is, and what it does with data.
class AboutScreen extends StatefulWidget {
  const AboutScreen({
    super.key,
    this.soundOn = true,
    this.onSound,
    this.musicOn = true,
    this.onMusic,
    this.onTutorial,
  });
  final bool soundOn;
  final void Function(bool on)? onSound;
  final VoidCallback? onTutorial;
  final bool musicOn;
  final void Function(bool on)? onMusic;

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  late var soundOn = widget.soundOn;
  late var musicOn = widget.musicOn;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final sections = [
      (l.howTitle, l.howBody),
      (l.aboutTitle, l.aboutBody),
      (l.privacyTitle, l.privacyBody),
    ];
    return Scaffold(
      appBar: AppBar(title: Text(l.helpTitle)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (widget.onSound != null) ...[
                  sectionTitle(l.settingsTitle),
                  SwitchListTile(
                    title: Text(l.soundEffects),
                    value: soundOn,
                    onChanged: (on) {
                      setState(() => soundOn = on);
                      widget.onSound!(on);
                    },
                  ),
                ],
                if (widget.onMusic != null)
                  SwitchListTile(
                    title: Text(l.music),
                    value: musicOn,
                    onChanged: (on) {
                      setState(() => musicOn = on);
                      widget.onMusic!(on);
                    },
                  ),
                if (widget.onTutorial != null)
                  OutlinedButton(
                    onPressed: () {
                      widget.onTutorial!();
                      Navigator.pop(context);
                    },
                    child: Text(l.tutorialAgain),
                  ),
                for (final (title, body) in sections)
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(top: 14),
                    padding: const EdgeInsets.all(16),
                    decoration: card(panel, radius: 12, by: 2),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontFamily: displayFont,
                            fontWeight: FontWeight.w700,
                            fontSize: 21,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(body, style: const TextStyle(height: 1.55)),
                      ],
                    ),
                  ),
                const SizedBox(height: 20),
                OutlinedButton(
                  onPressed: () => showLicensePage(
                    context: context,
                    applicationName: l.title,
                  ),
                  child: Text(l.licences),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
