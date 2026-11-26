import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:flutter_soloud/flutter_soloud.dart';

const int _sr = 44100;

Uint8List _wav(List<double> s) {
  final n = s.length;
  final b = ByteData(44 + n * 2);
  void str(int o, String t) {
    for (var i = 0; i < t.length; i++) {
      b.setUint8(o + i, t.codeUnitAt(i));
    }
  }

  str(0, 'RIFF');
  b.setUint32(4, 36 + n * 2, Endian.little);
  str(8, 'WAVEfmt ');
  b.setUint32(16, 16, Endian.little);
  b.setUint16(20, 1, Endian.little);
  b.setUint16(22, 1, Endian.little);
  b.setUint32(24, _sr, Endian.little);
  b.setUint32(28, _sr * 2, Endian.little);
  b.setUint16(32, 2, Endian.little);
  b.setUint16(34, 16, Endian.little);
  str(36, 'data');
  b.setUint32(40, n * 2, Endian.little);
  for (var i = 0; i < n; i++) {
    b.setInt16(44 + i * 2, (s[i].clamp(-1.0, 1.0) * 32000).round(), Endian.little);
  }
  return b.buffer.asUint8List();
}

List<double> _tone(List<double> freqs, double dur, double decay) {
  final n = (dur * _sr).round();
  final out = List<double>.filled(n, 0);
  for (final f in freqs) {
    for (var i = 0; i < n; i++) {
      final t = i / _sr;
      final env = math.min(1.0, t / 0.004) * math.exp(-t * decay);
      out[i] += math.sin(2 * math.pi * f * t) * env * 0.4 / freqs.length +
          math.sin(2 * math.pi * f * 2.01 * t) * env * 0.08 / freqs.length;
    }
  }
  return out;
}

Uint8List _pop() {
  // soft wooden "tock": short low sine with quick pitch drop
  const n = 6000;
  final out = List<double>.filled(n, 0);
  var ph = 0.0;
  for (var i = 0; i < n; i++) {
    final t = i / _sr;
    final f = 220 + 260 * math.exp(-t * 40);
    ph += 2 * math.pi * f / _sr;
    out[i] = math.sin(ph) * math.exp(-t * 28) * 0.7;
  }
  return _wav(out);
}

Uint8List _nope() => _wav(_tone([196], 0.25, 14));
Uint8List _chime() => _wav(_tone([523.25, 783.99, 1046.5], 1.6, 3.2));

Uint8List _reveal() {
  final out = <double>[];
  const notes = [523.25, 659.25, 783.99, 1046.5];
  for (var k = 0; k < notes.length; k++) {
    final t = _tone([notes[k]], 0.9, 4);
    final start = (k * 0.18 * _sr).round();
    while (out.length < start + t.length) {
      out.add(0);
    }
    for (var i = 0; i < t.length; i++) {
      out[start + i] += t[i];
    }
  }
  return _wav(out);
}

class Sfx {
  AudioSource? _pop1, _nope1, _chime1, _reveal1;
  bool ready = false;
  bool enabled = true;

  Future<void> init() async {
    try {
      await SoLoud.instance.init();
      _pop1 = await SoLoud.instance.loadMem('pop.wav', _pop());
      _nope1 = await SoLoud.instance.loadMem('nope.wav', _nope());
      _chime1 = await SoLoud.instance.loadMem('chime.wav', _chime());
      _reveal1 = await SoLoud.instance.loadMem('reveal.wav', _reveal());
      ready = true;
    } catch (e) {
      debugPrint('Audio init failed: $e');
    }
  }

  void _play(AudioSource? s, double v) {
    if (!ready || !enabled || s == null) return;
    try {
      SoLoud.instance.play(s, volume: v);
    } catch (e) {
      debugPrint('play failed: $e');
    }
  }

  void pop() => _play(_pop1, 0.9);
  void nope() => _play(_nope1, 0.5);
  void chime() => _play(_chime1, 0.7);
  void reveal() => _play(_reveal1, 0.8);
}
