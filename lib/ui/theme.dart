import 'package:flutter/material.dart';

/// A printed look: cream paper, black ink and a few flat spot colours.
const ink = Color(0xff201e1a);
const paper = Color(0xfff2ecdd);
const panel = Color(0xfffffcf3);
const panelDark = Color(0xffe9e1cc);
const teal = Color(0xff13735f);
const gold = Color(0xffa8710f);
const warn = Color(0xff9a5708);
const bad = Color(0xffbf352d);
const good = Color(0xff1f7a4c);
const muted = Color(0xff6a6457);

const lime = Color(0xffc8dd5e);
const coral = Color(0xfff2766a);
const sky = Color(0xff8fc3e8);
const butter = Color(0xfff2c94c);
const lilac = Color(0xffc3b1e8);
const mint = Color(0xff9fd8bd);
const peach = Color(0xfff4ac6d);

/// Both ship with iOS, so nothing is downloaded or bundled. Elsewhere the
/// platform's own sans and serif stand in.
const bodyFont = 'Avenir Next';
const displayFont = 'American Typewriter';

/// The hard offset shadow of something cut out and laid on the page.
List<BoxShadow> lift([double by = 3]) => [
  BoxShadow(color: ink, offset: Offset(by, by)),
];

BoxDecoration card(Color color, {double radius = 14, double by = 3}) =>
    BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: ink, width: 1.6),
      boxShadow: lift(by),
    );

ThemeData printTheme() {
  const shape = StadiumBorder(side: BorderSide(color: ink, width: 1.6));
  return ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: paper,
    fontFamily: bodyFont,
    useMaterial3: true,
    colorScheme: const ColorScheme.light(
      primary: ink,
      onPrimary: paper,
      secondary: teal,
      secondaryContainer: butter,
      onSecondaryContainer: ink,
      surface: paper,
      onSurface: ink,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: paper,
      foregroundColor: ink,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: TextStyle(
        fontFamily: displayFont,
        color: ink,
        fontSize: 22,
        fontWeight: FontWeight.w700,
      ),
    ),
    cardTheme: const CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(14)),
        side: BorderSide(color: ink, width: 1.4),
      ),
    ),
    dialogTheme: const DialogThemeData(
      backgroundColor: paper,
      titleTextStyle: TextStyle(
        fontFamily: displayFont,
        color: ink,
        fontSize: 22,
        fontWeight: FontWeight.w700,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(18)),
        side: BorderSide(color: ink, width: 2),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(shape: const StadiumBorder()),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(shape: shape, foregroundColor: ink),
    ),
    navigationBarTheme: const NavigationBarThemeData(
      backgroundColor: panel,
      indicatorColor: butter,
      labelTextStyle: WidgetStatePropertyAll(
        TextStyle(fontFamily: bodyFont, fontSize: 12, color: ink),
      ),
    ),
  );
}

Widget sectionTitle(String text) => Padding(
  padding: const EdgeInsets.only(top: 22, bottom: 10),
  child: Text(
    text,
    style: const TextStyle(
      fontFamily: displayFont,
      fontWeight: FontWeight.w700,
      fontSize: 18,
      color: ink,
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
          Container(
            height: 12,
            decoration: BoxDecoration(
              color: panel,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: ink, width: 1.4),
            ),
            alignment: Alignment.centerLeft,
            clipBehavior: Clip.antiAlias,
            child: FractionallySizedBox(
              widthFactor: (value / 100).clamp(0, 1),
              heightFactor: 1,
              child: ColoredBox(color: color),
            ),
          ),
          if (hint != null)
            Text(hint, style: const TextStyle(color: muted, fontSize: 12)),
        ],
      ),
    );
