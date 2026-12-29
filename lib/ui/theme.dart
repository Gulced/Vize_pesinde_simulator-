import 'package:flutter/material.dart';

/// A management sim at night: deep slate, one gold accent, quiet tints.
const ink = Color(0xffeef1f7); // Text on the dark surfaces.
const paper = Color(0xff0d121c);
const panel = Color(0xff171f2e);
const panelDark = Color(0xff27324a);
const teal = Color(0xff35c7b5);
const gold = Color(0xffe8b84a);
const warn = Color(0xffffb454);
const bad = Color(0xffff6b72);
const good = Color(0xff45d39a);
const muted = Color(0xff98a4bb);
const navy = Color(0xff2f66e0);
const burgundy = gold; // The accent: underlines, the current step.
const manila = Color(0xff2b3a58);

// Tinted surfaces.
const lime = Color(0xff33492c);
const coral = Color(0xff552c35);
const sky = Color(0xff1d3a5c);
const butter = Color(0xff52401f);
const lilac = Color(0xff38315f);
const mint = Color(0xff19483d);
const peach = Color(0xff553826);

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
const displayFont = 'Avenir Next Condensed';
const numberFont = 'DIN Alternate';
const typeFont = 'American Typewriter';

/// Depth under a surface.
List<BoxShadow> lift([double by = 3]) => [
  BoxShadow(
    color: const Color(0x66000000),
    offset: Offset(0, by),
    blurRadius: by * 4,
  ),
];

/// A surface catching light from above.
LinearGradient sheen(Color color) => LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [
    Color.lerp(color, Colors.white, .07)!,
    Color.lerp(color, Colors.black, .14)!,
  ],
);

BoxDecoration card(Color color, {double radius = 14, double by = 3}) =>
    BoxDecoration(
      gradient: sheen(color),
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: const Color(0x1fffffff)),
      boxShadow: lift(by),
    );

ThemeData printTheme() {
  const corners = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(12)),
  );
  const title = TextStyle(
    fontFamily: displayFont,
    color: ink,
    fontSize: 24,
    fontWeight: FontWeight.w700,
  );
  return ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: paper,
    fontFamily: bodyFont,
    useMaterial3: true,
    colorScheme: const ColorScheme.dark(
      primary: navy,
      onPrimary: Colors.white,
      secondary: gold,
      onSecondary: paper,
      secondaryContainer: manila,
      onSecondaryContainer: ink,
      surface: paper,
      onSurface: ink,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(
        fontSize: 17,
        height: 1.35,
        color: ink,
        fontWeight: FontWeight.w500,
      ),
      bodyMedium: TextStyle(
        fontSize: 15.5,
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
      shadowColor: Colors.black,
      surfaceTintColor: Colors.transparent,
      margin: EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        side: BorderSide(color: Color(0x1fffffff)),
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
        shape: corners,
        elevation: 5,
        shadowColor: Colors.black,
        textStyle: const TextStyle(
          fontFamily: bodyFont,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: corners,
        foregroundColor: ink,
        backgroundColor: panel,
        side: const BorderSide(color: Color(0x33ffffff)),
        textStyle: const TextStyle(
          fontFamily: bodyFont,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    chipTheme: const ChipThemeData(
      side: BorderSide(color: Color(0x33ffffff)),
      selectedColor: manila,
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: gold),
    ),
    navigationBarTheme: const NavigationBarThemeData(
      backgroundColor: panel,
      indicatorColor: manila,
      labelTextStyle: WidgetStatePropertyAll(
        TextStyle(fontFamily: bodyFont, fontSize: 12, color: ink),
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
                  gradient: sheen(color),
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
