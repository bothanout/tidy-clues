import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../audio/sfx.dart';
import '../ads/ad_service.dart';
import '../rooms.dart';
import 'game_screen.dart';

const kAmber = Color(0xFFFFB84D);
const kCream = Color(0xFFFFF4E1);
const kMint = Color(0xFF7FF0C8);

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Sfx sfx = Sfx();
  int done = 0; // rooms completed in order
  SharedPreferences? prefs;

  @override
  void initState() {
    super.initState();
    sfx.init();
    SharedPreferences.getInstance().then((p) {
      prefs = p;
      setState(() => done = p.getInt('done') ?? 0);
    });
  }

  Future<void> _open(int index) async {
    final finished = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
          builder: (_) => GameScreen(room: kRooms[index], sfx: sfx)),
    );
    if (finished == true && index + 1 > done) {
      done = index + 1;
      await prefs?.setInt('done', done);
      if (done == 1) AdService.instance.allowAds();
      setState(() {});
    }
    if (finished == true) AdService.instance.maybeShowInterstitial(done);
  }

  @override
  Widget build(BuildContext context) {
    final mysteries = <String>[];
    for (final r in kRooms) {
      if (!mysteries.contains(r.mystery)) mysteries.add(r.mystery);
    }
    return Scaffold(
      body: Stack(children: [
        Positioned.fill(
          child: Opacity(
            opacity: 0.18,
            child: Image.asset('assets/bg1.jpg', fit: BoxFit.cover),
          ),
        ),
        SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
            children: [
              Row(children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Image.asset('assets/icon.png', width: 64, height: 64),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Tidy Clues',
                          style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.w900,
                              color: kAmber)),
                      Text('Room Mystery',
                          style: TextStyle(fontSize: 16, color: kCream)),
                    ],
                  ),
                ),
              ]),
              const SizedBox(height: 10),
              const Text(
                  'Tidy each room. Every item you place reveals a clue.',
                  style: TextStyle(color: kCream, fontSize: 15)),
              for (final m in mysteries) ...[
                const SizedBox(height: 22),
                Text(m,
                    style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: kMint)),
                const SizedBox(height: 10),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.9,
                  children: [
                    for (var i = 0; i < kRooms.length; i++)
                      if (kRooms[i].mystery == m) _tile(i),
                  ],
                ),
              ],
            ],
          ),
        ),
      ]),
    );
  }

  Widget _tile(int i) {
    final r = kRooms[i];
    final unlocked = i <= done;
    final complete = i < done;
    return GestureDetector(
      onTap: unlocked ? () => _open(i) : null,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: r.colors),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
              color: complete ? kMint : Colors.white24, width: complete ? 2 : 1),
        ),
        padding: const EdgeInsets.all(12),
        child: Opacity(
          opacity: unlocked ? 1 : 0.45,
          child: Row(children: [
            Text('${r.id}',
                style: const TextStyle(
                    fontSize: 26, fontWeight: FontWeight.w900, color: kAmber)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(r.title,
                  style: const TextStyle(
                      fontWeight: FontWeight.w700, color: kCream)),
            ),
            Icon(
                complete
                    ? Icons.check_circle
                    : (unlocked ? Icons.play_circle : Icons.lock),
                color: complete ? kMint : kCream),
          ]),
        ),
      ),
    );
  }
}
