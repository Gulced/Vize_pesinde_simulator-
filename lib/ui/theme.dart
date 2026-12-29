import 'package:flutter/material.dart';

const panel = Color(0xff182638);
const panelDark = Color(0xff111d2a);
const teal = Color(0xff41b9ad);
const gold = Color(0xffd6ac62);
const warn = Color(0xffe5a24a);
const bad = Color(0xffe16b70);
const good = Color(0xff65c69d);
const muted = Color(0xffa5b1c2);

Widget sectionTitle(String text) => Padding(
  padding: const EdgeInsets.only(top: 20, bottom: 8),
  child: Text(
    text.toUpperCase(),
    style: const TextStyle(
      letterSpacing: 2,
      fontWeight: FontWeight.w800,
      fontSize: 12,
      color: muted,
    ),
  ),
);

/// A labelled 0 to 100 value; the number is always shown beside the bar.
Widget meter(String label, int value, {Color color = teal, String? hint}) =>
    Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(label)),
              Text(
                '$value/100',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: value / 100,
            color: color,
            backgroundColor: const Color(0xff273c4a),
            minHeight: 7,
            borderRadius: BorderRadius.circular(8),
          ),
          if (hint != null)
            Text(hint, style: const TextStyle(color: muted, fontSize: 12)),
        ],
      ),
    );
