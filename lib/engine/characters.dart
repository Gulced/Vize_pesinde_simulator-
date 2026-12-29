import 'dart:convert';

/// How someone earns. Each proves a settled life its own way; none is better.
enum Employment { salaried, owner, student }

class CharacterDefinition {
  const CharacterDefinition({
    required this.id,
    required this.name,
    required this.professionTr,
    required this.professionEn,
    required this.homeTr,
    required this.homeEn,
    required this.balance,
    required this.income,
    required this.expenses,
    this.look = const {},
    this.employment = Employment.salaried,
    this.years = 2,
  });
  final Employment employment;

  /// Years in the current job or business when the career starts.
  final int years;

  /// Starting portrait; the player can change every part.
  final Map<String, int> look;
  final String id, name, professionTr, professionEn, homeTr, homeEn;
  final int balance, income, expenses;
  String profession(bool tr) => tr ? professionTr : professionEn;
  String home(bool tr) => tr ? homeTr : homeEn;
  factory CharacterDefinition.fromJson(Map<String, dynamic> data) {
    String text(String key) {
      final value = data[key];
      if (value is! String || value.isEmpty) {
        throw FormatException('Invalid $key');
      }
      return value;
    }

    int money(String key) {
      final value = data[key];
      if (value is! int || value < 0 || value > 1000000) {
        throw FormatException('Invalid $key');
      }
      return value;
    }

    final look = data['look'] ?? const <String, dynamic>{};
    if (look is! Map || look.values.any((v) => v is! int || v < 0 || v > 9)) {
      throw const FormatException('Invalid look');
    }

    final employment = Employment.values.asNameMap()[data['employment']];
    if (employment == null) throw const FormatException('Invalid employment');

    return CharacterDefinition(
      employment: employment,
      years: money('years'),
      look: Map.unmodifiable(look.cast<String, int>()),
      id: text('id'),
      name: text('name'),
      professionTr: text('professionTr'),
      professionEn: text('professionEn'),
      homeTr: text('homeTr'),
      homeEn: text('homeEn'),
      balance: money('balance'),
      income: money('income'),
      expenses: money('expenses'),
    );
  }
}

class CharacterCatalog {
  CharacterCatalog(this.characters);
  final List<CharacterDefinition> characters;
  factory CharacterCatalog.fromJson(String source) {
    final decoded = jsonDecode(source);
    if (decoded is! List || decoded.isEmpty) {
      throw const FormatException('Empty character catalog');
    }
    final items = decoded.map((v) {
      if (v is! Map<String, dynamic>) {
        throw const FormatException('Invalid character');
      }
      return CharacterDefinition.fromJson(v);
    }).toList();
    if (items.map((c) => c.id).toSet().length != items.length) {
      throw const FormatException('Duplicate character');
    }
    return CharacterCatalog(List.unmodifiable(items));
  }
  CharacterDefinition find(String id) => characters.firstWhere(
    (c) => c.id == id,
    orElse: () => throw FormatException('Unknown character: $id'),
  );
}
