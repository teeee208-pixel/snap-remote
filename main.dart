import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const MaterialApp(
    debugShowCheckedModeBanner: false, home: RemotePage()));

class RemotePage extends StatelessWidget {
  const RemotePage({super.key});

  // المكان اللي هيتحط فيه كود الإرسال للريسيفر لما نعرف أوامره
  void send(BuildContext context, String key) {
    HapticFeedback.lightImpact();
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(
          content: Text('ضغطت: $key (لسه مش متوصل بالريسيفر)'),
          duration: const Duration(milliseconds: 700)));
  }

  @override
  Widget build(BuildContext context) {
    const red = Color(0xFFC9433D), light = Color(0xFFEEE9C4);
    const colors = {
      'PWR': red,
      'TV PWR': light,
      'VOL−': light,
      'VOL+': light,
      'TVIN': light,
      'AUDIO': red,
      'EPG': Color(0xFF1FA95A),
      'SUB': Color(0xFFF2CD1B),
      'TTX/CC': Color(0xFF2596D1),
      'OK': Color(0xFF8FD0F5),
    };
    const rows = [
      ['PWR', '', '', 'TV PWR'],
      ['MUTE', 'VOL−', 'VOL+', 'TVIN'],
      ['TV/R', 'TIMESHIFT', 'YouTube', 'SOURCE'],
      ['▶', '❚❚', '■', '●'],
      ['AUDIO', 'EPG', 'SUB', 'TTX/CC'],
      ['MENU', '▲', 'EXIT'],
      ['◀', 'OK', '▶ '],
      ['SAT', '▼', 'INFO'],
      ['⏮', 'IPTV', '⏪'],
      ['⏭', 'VOD', '⏩'],
      ['1', '2 ABC', '3 DEF'],
      ['4 GHI', '5 JKL', '6 MNO'],
      ['7 PQRS', '8 TUV', '9 WXYZ'],
      ['FAV', '0', 'RECALL'],
    ];

    Widget button(String k) {
      if (k.isEmpty) return const SizedBox();
      final bg = colors[k] ?? const Color(0xFF2E4050);
      return Padding(
        padding: const EdgeInsets.all(5),
        child: FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: bg,
            foregroundColor:
                bg.computeLuminance() > 0.4 ? Colors.black : Colors.white,
            padding: EdgeInsets.zero,
            minimumSize: const Size.fromHeight(48),
          ),
          onPressed: () => send(context, k.trim()),
          child: FittedBox(child: Text(k.trim())),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFF1D2A36),
      body: SafeArea(
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: ListView(
            padding: const EdgeInsets.all(14),
            children: [
              for (final r in rows)
                Row(children: [for (final k in r) Expanded(child: button(k))]),
            ],
          ),
        ),
      ),
    );
  }
}
