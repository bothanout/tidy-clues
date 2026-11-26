import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../ads/ad_service.dart';
import '../audio/sfx.dart';
import '../models.dart';
import 'home_screen.dart';

class GameScreen extends StatefulWidget {
  final Room room;
  final Sfx sfx;
  const GameScreen({super.key, required this.room, required this.sfx});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with TickerProviderStateMixin {
  late final List<Item> tray;
  final Map<String, List<Item>> placed = {};
  final List<String> clues = [];
  String? hintZone;
  Item? hintItem;
  String? shaking;
  late final AnimationController _pulse;

  @override
  void initState() {
    super.initState();
    tray = List.of(widget.room.items)..shuffle(math.Random());
    _pulse = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 900))
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  void _drop(Item it, Zone z) {
    if (it.zone == z.key) {
      widget.sfx.pop();
      setState(() {
        tray.remove(it);
        placed.putIfAbsent(z.key, () => []).add(it);
        clues.add(it.clue);
        if (hintItem == it) {
          hintItem = null;
          hintZone = null;
        }
      });
      if (tray.isEmpty) _finish();
    } else {
      widget.sfx.nope();
      setState(() => shaking = z.key);
      Future.delayed(const Duration(milliseconds: 350), () {
        if (mounted) setState(() => shaking = null);
      });
    }
  }

  Future<void> _finish() async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    widget.sfx.reveal();
    final r = widget.room;
    final last = r.id == kLastRoomId;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1B3A4C),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        title: Row(children: [
          const Icon(Icons.search, color: kMint),
          const SizedBox(width: 8),
          Expanded(
              child: Text('${r.title}: what happened',
                  style: const TextStyle(color: kAmber))),
        ]),
        content: SingleChildScrollView(
          child: Text(r.story,
              style: const TextStyle(color: kCream, fontSize: 17, height: 1.4)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(last ? 'Close the case' : 'Continue',
                style: const TextStyle(color: kMint, fontSize: 16)),
          ),
        ],
      ),
    );
    if (mounted) Navigator.of(context).pop(true);
  }

  Future<void> _hint() async {
    if (tray.isEmpty) return;
    // The first room never shows an ad, the hint is free there.
    final ok = widget.room.id == 1 || !AdService.instance.adsAllowed
        ? true
        : await AdService.instance.showRewardedHint();
    if (!ok || !mounted) return;
    final it = tray.first;
    setState(() {
      hintItem = it;
      hintZone = it.zone;
    });
    widget.sfx.chime();
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.room;
    final total = r.items.length;
    final doneN = total - tray.length;
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: r.colors),
        ),
        child: SafeArea(
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 4, 8, 0),
              child: Row(children: [
                IconButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    icon: const Icon(Icons.arrow_back, color: kCream)),
                Expanded(
                  child: Text('${r.id}. ${r.title}',
                      style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: kAmber)),
                ),
                IconButton(
                  tooltip: 'Sound',
                  onPressed: () =>
                      setState(() => widget.sfx.enabled = !widget.sfx.enabled),
                  icon: Icon(
                      widget.sfx.enabled ? Icons.volume_up : Icons.volume_off,
                      color: kCream),
                ),
                IconButton(
                  tooltip: 'Hint',
                  onPressed: _hint,
                  icon: const Icon(Icons.lightbulb, color: kAmber),
                ),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: LinearProgressIndicator(
                value: doneN / total,
                color: kMint,
                backgroundColor: Colors.white12,
                minHeight: 6,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            Container(
              height: 64,
              margin: const EdgeInsets.fromLTRB(20, 10, 20, 6),
              padding: const EdgeInsets.symmetric(horizontal: 14),
              alignment: Alignment.centerLeft,
              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: kMint.withValues(alpha: 0.5)),
              ),
              child: Row(children: [
                const Icon(Icons.search, color: kMint),
                const SizedBox(width: 10),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: Text(
                      clues.isEmpty
                          ? 'Drag each item to where it belongs. Clues appear here.'
                          : 'Clue: ${clues.last}',
                      key: ValueKey(clues.length),
                      style: const TextStyle(color: kCream, fontSize: 15),
                    ),
                  ),
                ),
              ]),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 6, 20, 6),
                children: [for (final z in r.zones) _zone(z)],
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
              decoration: const BoxDecoration(
                color: Colors.black38,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 10,
                runSpacing: 10,
                children: [for (final it in tray) _chip(it)],
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _chip(Item it, {bool ghost = false}) {
    final isHint = hintItem == it;
    final body = Container(
      width: 96,
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF4E1),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: isHint ? kMint : Colors.black45,
              blurRadius: isHint ? 14 : 5)
        ],
      ),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(it.icon, size: 30, color: const Color(0xFF4B2A5C)),
        const SizedBox(height: 3),
        Text(it.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xFF0E2A3A))),
      ]),
    );
    return Draggable<Item>(
      data: it,
      feedback: Material(color: Colors.transparent, child: body),
      childWhenDragging: Opacity(opacity: 0.25, child: body),
      child: body,
    );
  }

  Widget _zone(Zone z) {
    final items = placed[z.key] ?? [];
    final hinted = hintZone == z.key;
    return DragTarget<Item>(
      onWillAcceptWithDetails: (_) => true,
      onAcceptWithDetails: (d) => _drop(d.data, z),
      builder: (context, cand, rej) {
        final hot = cand.isNotEmpty;
        return AnimatedBuilder(
          animation: _pulse,
          builder: (context, _) {
            final glow = hinted ? 0.4 + 0.5 * _pulse.value : (hot ? 0.8 : 0.0);
            return AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: EdgeInsets.only(
                  bottom: 12, left: shaking == z.key ? 10 : 0),
              padding: const EdgeInsets.all(12),
              constraints: const BoxConstraints(minHeight: 84),
              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                    color: Color.lerp(Colors.white24, kMint, glow)!,
                    width: 2),
                boxShadow: [
                  if (glow > 0)
                    BoxShadow(
                        color: kMint.withValues(alpha: glow * 0.5),
                        blurRadius: 16)
                ],
              ),
              child: Row(children: [
                Column(mainAxisSize: MainAxisSize.min, children: [
                  Icon(z.icon, color: kAmber, size: 34),
                  Text(z.name,
                      style: const TextStyle(color: kCream, fontSize: 12)),
                ]),
                const SizedBox(width: 14),
                Expanded(
                  child: Wrap(spacing: 8, runSpacing: 8, children: [
                    for (final it in items)
                      Chip(
                        avatar: Icon(it.icon, size: 18, color: kMint),
                        label: Text(it.label),
                        backgroundColor: const Color(0xFF1B3A4C),
                        side: const BorderSide(color: kMint),
                      ),
                  ]),
                ),
              ]),
            );
          },
        );
      },
    );
  }
}

const int kLastRoomId = 20;
