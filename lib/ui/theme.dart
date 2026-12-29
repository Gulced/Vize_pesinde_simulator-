import 'package:flutter/material.dart';

/// A travel journal: warm cream pages, petrol blue-green, terracotta and
/// mustard, which sit well beside the portraits.
const ink = Color(0xff1f2f35); // Text on the pages.
const paper = Color(0xfff5f0e6);
const panel = Color(0xfffffdf8);
const panelDark = Color(0xffe8e0d0);
const teal = Color(0xff17807a);
const gold = Color(0xffe8b84a); // Rim light and the app icon.
const accent = Color(0xffb0512f);
const warn = Color(0xff95600a);
const bad = Color(0xffb5333a);
const good = Color(0xff2a7349);
const muted = Color(0xff5b6b70);
const navy = Color(0xff17656b);
const burgundy = accent; // The accent: underlines, the current step.
const manila = Color(0xffcde3df);

// Tinted surfaces.
const lime = Color(0xffe3ebd1);
const coral = Color(0xfff5ddd2);
const sky = Color(0xffdae7ec);
const butter = Color(0xfff7e8c0);
const lilac = Color(0xffe7e1ec);
const mint = Color(0xffd5e9e1);
const peach = Color(0xfff6dfc9);

// Paint for the drawings, which keep their own light.
const line = Color(0xff1a1410);
const chalk = Color(0xfffbf8f0);
const artTeal = Color(0xff1f6152);
const artLime = Color(0xffbcc47e);
const artCoral = Color(0xffcf7560);
const artSky = Color(0xff9db7cc);
const artButter = Color(0xffdfb663);
const artLilac = Color(0xffb7a8c2);
const artMint = Color(0xff9fbfa8);
const artPeach = Color(0xffd9a176);

/// All ship with iOS, so nothing is downloaded or bundled. Elsewhere the
/// platform's own sans stands in.
const bodyFont = 'Avenir Next';
const displayFont = 'Futura'; // Headings, as on airport signs.
const numberFont = 'Avenir Next';
const typeFont = bodyFont;

/// Depth under a surface.
List<BoxShadow> lift([double by = 3]) => [
  BoxShadow(
    color: const Color(0x1f3b3024),
    offset: Offset(0, by),
    blurRadius: by * 4,
  ),
];

/// A flat surface with a hairline edge. [by] lifts it off the page a little.
BoxDecoration card(Color color, {double radius = 12, double by = 0}) =>
    BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: const Color(0x2e17656b)),
      boxShadow: by == 0 ? null : lift(by / 2),
    );

ThemeData printTheme() {
  const title = TextStyle(
    fontFamily: displayFont,
    color: ink,
    fontSize: 24,
    fontWeight: FontWeight.w700,
  );
  return ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: paper,
    fontFamily: bodyFont,
    useMaterial3: true,
    colorScheme: const ColorScheme.light(
      primary: navy,
      onPrimary: Colors.white,
      secondary: accent,
      onSecondary: paper,
      secondaryContainer: manila,
      onSecondaryContainer: ink,
      surface: paper,
      onSurface: ink,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(
        fontSize: 18,
        height: 1.35,
        color: ink,
        fontWeight: FontWeight.w500,
      ),
      bodyMedium: TextStyle(
        fontSize: 16.5,
        height: 1.4,
        color: ink,
        fontWeight: FontWeight.w500,
      ),
      titleMedium: TextStyle(fontSize: 17, color: ink),
    ),
    listTileTheme: const ListTileThemeData(
      titleTextStyle: TextStyle(
        fontFamily: displayFont,
        fontWeight: FontWeight.w700,
        fontSize: 18,
        color: ink,
      ),
      subtitleTextStyle: TextStyle(
        fontFamily: bodyFont,
        fontSize: 14,
        height: 1.4,
        color: muted,
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: paper,
      foregroundColor: ink,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: title,
    ),
    cardTheme: const CardThemeData(
      elevation: 3,
      shadowColor: Color(0x553b3024),
      surfaceTintColor: Colors.transparent,
      margin: EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        side: BorderSide(color: Color(0x2e17656b)),
      ),
    ),
    dialogTheme: const DialogThemeData(
      backgroundColor: panel,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: title,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(14)),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        shape: const StadiumBorder(),
        minimumSize: const Size(52, 52),
        elevation: 5,
        shadowColor: const Color(0x663b3024),
        textStyle: const TextStyle(
          fontFamily: bodyFont,
          fontWeight: FontWeight.w700,
          fontSize: 17,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: const StadiumBorder(),
        minimumSize: const Size(48, 48),
        foregroundColor: ink,
        backgroundColor: panel,
        side: const BorderSide(color: Color(0x5517656b)),
        textStyle: const TextStyle(
          fontFamily: bodyFont,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    chipTheme: const ChipThemeData(
      side: BorderSide(color: Color(0x5517656b)),
      selectedColor: manila,
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: accent),
    ),
    navigationBarTheme: const NavigationBarThemeData(
      backgroundColor: panel,
      indicatorColor: manila,
      labelTextStyle: WidgetStatePropertyAll(
        TextStyle(fontFamily: bodyFont, fontSize: 13.5, color: ink),
      ),
    ),
  );
}

Widget sectionTitle(String text) => Padding(
  padding: const EdgeInsets.only(top: 22, bottom: 10),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        text,
        style: const TextStyle(
          fontFamily: displayFont,
          fontWeight: FontWeight.w700,
          fontSize: 22,
          color: ink,
        ),
      ),
      const SizedBox(height: 4),
      // A short red-pencil underline.
      const SizedBox(width: 36, height: 3, child: ColoredBox(color: burgundy)),
    ],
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
                style: const TextStyle(
                  fontFamily: numberFont,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Container(
            height: 10,
            decoration: BoxDecoration(
              color: panelDark,
              borderRadius: BorderRadius.circular(8),
            ),
            alignment: Alignment.centerLeft,
            clipBehavior: Clip.antiAlias,
            child: FractionallySizedBox(
              widthFactor: (value / 100).clamp(0, 1),
              heightFactor: 1,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          if (hint != null)
            Text(hint, style: const TextStyle(color: muted, fontSize: 12)),
        ],
      ),
    );
