import 'package:flutter/material.dart';

import 'doodle_icon.dart';
import 'paper.dart';
import '../engine/news.dart';
import '../engine/people.dart';
import 'event_card.dart';
import 'portrait.dart';
import 'theme.dart';
import 'view_context.dart';

/// The people around the player and the fictional news.
class PeopleTab extends StatelessWidget {
  const PeopleTab(this.v, {super.key, required this.onReply});
  final ViewContext v;
  final void Function(Person person, String replyId) onReply;

  Future<void> talk(BuildContext context, Person person) async {
    final game = v.game;
    final line = game.lineFor(person);
    final replyId = await showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text('${person.firstName}: “${line.text.of(v.turkish)}”'),
        children: [
          for (final reply in line.replies)
            ListTile(
              title: Text(reply.text.of(v.turkish)),
              subtitle: Text(EventCard.describe(v.l, reply.effects)),
              enabled: game.canReply(reply),
              onTap: game.canReply(reply)
                  ? () => Navigator.pop(context, reply.id)
                  : null,
            ),
        ],
      ),
    );
    if (replyId != null) onReply(person, replyId);
  }

  String? status(Person person) {
    final s = v.game.state;
    final spoken = s.history.lastIndexWhere(
      (e) => e.key.startsWith('talk:${person.name}:'),
    );
    if (spoken < 0) return null;
    final left = s.history[spoken].day + talkCooldown - s.day;
    return left > 0 ? v.l.talkAgain(left) : null;
  }

  @override
  Widget build(BuildContext context) {
    final l = v.l;
    return TabList(
      children: [
        PageBanner(
          title: l.tabPeople,
          art: BannerArt.people,
          color: const Color(0xff3f6b77),
        ),
        sectionTitle(l.people),
        for (final person in Person.values)
          Card(
            color: panel,
            child: ListTile(
              leading: Portrait(person.look, size: 56, label: person.firstName),
              title: Text('${person.firstName} · ${person.role.of(v.turkish)}'),
              subtitle: Text(
                status(person) ??
                    (v.game.canTalk(person) ? l.wantsToTalk : l.talkLater),
              ),
              enabled: !v.locked && v.game.canTalk(person),
              onTap: !v.locked && v.game.canTalk(person)
                  ? () => talk(context, person)
                  : null,
            ),
          ),
        sectionTitle(l.news),
        for (final (index, (day, item)) in v.game.newsFeed.take(6).indexed)
          NewsTile(v, day: day, item: item, current: index == 0),
        Text(l.newsNote, style: const TextStyle(color: muted, fontSize: 12)),
      ],
    );
  }
}

/// A clipping from the game's own invented paper.
class NewsTile extends StatelessWidget {
  const NewsTile(
    this.v, {
    super.key,
    required this.day,
    required this.item,
    required this.current,
  });
  final ViewContext v;
  final int day;
  final NewsItem item;
  final bool current;

  @override
  Widget build(BuildContext context) => Card(
    color: current ? panel : panelDark,
    shape: const RoundedRectangleBorder(),
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              DoodleIcon(Doodle.news, size: 22, fill: current ? butter : null),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '${v.l.newsDay(day)}${current ? ' · ${v.l.inEffect}' : ''}',
                  style: const TextStyle(
                    fontFamily: typeFont,
                    fontSize: 12,
                    color: muted,
                  ),
                ),
              ),
            ],
          ),
          const Divider(color: ink, thickness: 1.2, height: 14),
          Text(
            item.title.of(v.turkish),
            style: const TextStyle(
              fontFamily: displayFont,
              fontWeight: FontWeight.w700,
              fontSize: 21,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            item.body.of(v.turkish),
            style: const TextStyle(fontFamily: 'Georgia', height: 1.45),
          ),
        ],
      ),
    ),
  );
}
