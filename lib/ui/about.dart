import 'package:flutter/material.dart';

import '../ads.dart';
import '../l10n/app_localizations.dart';
import '../links.dart';
import '../purchases.dart';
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
    this.premium,
    this.onBuy,
    this.onRestore,
    this.ads = const NoAds(),
  });
  final PremiumOffer? premium;
  final Future<PremiumOffer?> Function()? onBuy, onRestore;
  final Ads ads;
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
  late var premium = widget.premium;
  late final privacyChoices = widget.ads.hasPrivacyChoices();
  bool buying = false;

  /// Buying and restoring differ only in what to say when nothing changes.
  Future<void> ask(
    Future<PremiumOffer?> Function() request,
    String otherwise,
  ) async {
    setState(() => buying = true);
    final answer = await request();
    if (!mounted) return;
    setState(() {
      buying = false;
      premium = answer;
    });
    if (!(answer?.owned ?? false)) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(otherwise)));
    }
  }

  Widget premiumCard(AppLocalizations l, PremiumOffer offer) => Container(
    width: double.infinity,
    margin: const EdgeInsets.only(bottom: 14),
    padding: const EdgeInsets.all(16),
    decoration: card(butter, radius: 16, by: 2),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l.premiumTitle,
          style: const TextStyle(
            fontFamily: displayFont,
            fontWeight: FontWeight.w700,
            fontSize: 21,
          ),
        ),
        const SizedBox(height: 6),
        Text(offer.owned ? l.premiumOn : l.premiumBody),
        if (!offer.owned) ...[
          const SizedBox(height: 10),
          if (offer.price case final price?)
            FilledButton(
              onPressed: buying || widget.onBuy == null
                  ? null
                  : () => ask(widget.onBuy!, l.premiumFailed),
              child: Text(l.premiumBuy(price)),
            ),
          TextButton(
            onPressed: buying || widget.onRestore == null
                ? null
                : () => ask(widget.onRestore!, l.premiumNothing),
            child: Text(l.premiumRestore),
          ),
        ],
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final sections = [
      (l.howTitle, l.howBody),
      (l.aboutTitle, l.aboutBody),
      (l.privacyTitle, l.privacyBody),
      (l.securityTitle, l.securityBody),
      (l.supportTitle, l.supportBody),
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
                if (premium case final offer?) premiumCard(l, offer),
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
                        SelectableText(
                          body,
                          style: const TextStyle(height: 1.55),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 14),
                OutlinedButton.icon(
                  onPressed: () async {
                    final messenger = ScaffoldMessenger.of(context);
                    if (!await openPage(privacyPage)) {
                      messenger.showSnackBar(
                        SnackBar(content: Text(l.pageFailed)),
                      );
                    }
                  },
                  icon: const Icon(Icons.open_in_new),
                  label: Text(l.openPrivacyPage),
                ),
                FutureBuilder(
                  future: privacyChoices,
                  builder: (context, choices) => choices.data == true
                      ? TextButton(
                          onPressed: widget.ads.showPrivacyChoices,
                          child: Text(l.adPrivacy),
                        )
                      : const SizedBox(),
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
