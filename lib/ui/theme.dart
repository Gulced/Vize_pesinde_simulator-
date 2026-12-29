import 'package:flutter/material.dart';

/// Real desk materials: rag paper, fountain-pen ink and dyed card stock.
const ink = Color(0xff2a241d);
const paper = Color(0xffece4d2);
const panel = Color(0xfffbf8f0);
const panelDark = Color(0xffe2d8c2);
const teal = Color(0xff1f6152);
const gold = Color(0xff93661a);
const warn = Color(0xff8c5210);
const bad = Color(0xffa3362c);
const good = Color(0xff2c6b47);
const muted = Color(0xff6b6152);
const navy = Color(0xff24344f);
const burgundy = Color(0xff6e2a30);
const manila = Color(0xffd9bd84);

const lime = Color(0xffbcc47e);
const coral = Color(0xffcf7560);
const sky = Color(0xff9db7cc);
const butter = Color(0xffdfb663);
const lilac = Color(0xffb7a8c2);
const mint = Color(0xff9fbfa8);
const peach = Color(0xffd9a176);

/// All ship with iOS, so nothing is downloaded or bundled. Elsewhere the
/// platform's own sans and serif stand in.
const bodyFont = 'Avenir Next';
const displayFont = 'Georgia';
const numberFont = 'DIN Alternate';
const typeFont = 'American Typewriter';

/// The soft double shadow of card stock resting on a desk.
List<BoxShadow> lift([double by = 3]) => [
  BoxShadow(
    color: const Color(0x30402a10),
    offset: Offset(0, by),
    blurRadius: by * 3,
  ),
  const BoxShadow(
    color: Color(0x1f402a10),
    offset: Offset(0, 1),
    blurRadius: 2,
  ),
];

/// A surface catching light from above.
LinearGradient sheen(Color color) => LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [
    Color.lerp(color, Colors.white, .16)!,
    Color.lerp(color, const Color(0xff3a2a14), .07)!,
  ],
);

BoxDecoration card(Color color, {double radius = 14, double by = 3}) =>
    BoxDecoration(
      gradient: sheen(color),
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: const Color(0x2e3a2a14)),
      boxShadow: lift(by),
    );

ThemeData printTheme() {
  const corners = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(10)),
  );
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
      onPrimary: panel,
      secondary: teal,
      secondaryContainer: butter,
      onSecondaryContainer: ink,
      surface: paper,
      onSurface: ink,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(fontSize: 17, height: 1.35, color: ink),
      bodyMedium: TextStyle(fontSize: 15.5, height: 1.4, color: ink),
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
      shadowColor: Color(0x80402a10),
      surfaceTintColor: Colors.transparent,
      margin: EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        side: BorderSide(color: Color(0x2e3a2a14)),
      ),
    ),
    dialogTheme: const DialogThemeData(
      backgroundColor: paper,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: title,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(14)),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        shape: corners,
        elevation: 2,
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
        side: const BorderSide(color: Color(0x663a2a14)),
      ),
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
