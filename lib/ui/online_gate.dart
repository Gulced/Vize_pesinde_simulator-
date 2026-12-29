import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../network.dart';
import 'theme.dart';

/// Covers the whole game, dialogs included, while there is no connection.
class OnlineGate extends StatefulWidget {
  const OnlineGate({
    super.key,
    required this.network,
    required this.child,
    this.required = true,
  });
  final Network network;
  final bool required;
  final Widget child;

  @override
  State<OnlineGate> createState() => _OnlineGateState();
}

class _OnlineGateState extends State<OnlineGate> {
  bool online = true;
  late final Timer timer;

  @override
  void initState() {
    super.initState();
    check();
    timer = Timer.periodic(const Duration(seconds: 3), (_) => check());
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  Future<void> check() async {
    final now = await widget.network.online();
    if (mounted && now != online) setState(() => online = now);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final shut = widget.required && !online;
    return Stack(
      children: [
        ExcludeSemantics(excluding: shut, child: widget.child),
        if (shut)
          Positioned.fill(
            child: Material(
              color: paper,
              child: SafeArea(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      children: [
                        const Icon(Icons.wifi_off, size: 56, color: accent),
                        const SizedBox(height: 16),
                        Text(
                          l.offlineTitle,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontFamily: displayFont,
                            fontWeight: FontWeight.w700,
                            fontSize: 24,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l.offlineBody,
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: muted),
                        ),
                        const SizedBox(height: 20),
                        FilledButton(onPressed: check, child: Text(l.retry)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
