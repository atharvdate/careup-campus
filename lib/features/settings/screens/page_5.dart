import 'package:flutter/material.dart';
import 'page_3.dart' show Page3;
import 'page_4.dart' show Page4;
import 'page_6.dart' show Page6;
import 'page_10.dart' show Page10;

class Page5 extends StatefulWidget {
  const Page5({super.key});

  @override
  State<Page5> createState() => _Page5State();
}

class _Page5State extends State<Page5> {
  bool notifications = true;
  bool sms = true;

  @override
  Widget build(BuildContext context) {
    return AppScreen(
      header: header(
        'ALMOST DONE',
        'Stay informed',
        sub: 'Know straight away when your child is seen',
      ),
      footer: button(
        'Continue',
        () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const Page4()),
        ),
      ),
      children: [
        box(
          child: Column(
            children: [
              setting(
                Icons.notifications_none,
                'Notifications',
                'Instant alerts when your child is seen by the nurse',
                notifications,
                (value) {
                  setState(() => notifications = value);
                  debugPrint('Notifications ${value ? 'enabled' : 'disabled'}');
                },
              ),
              const SizedBox(height: 18),
              setting(
                Icons.chat_bubble_outline,
                'SMS backup',
                'Also send alerts by SMS to +966 5• ••• 214',
                sms,
                (value) {
                  setState(() => sms = value);
                  debugPrint('SMS backup ${value ? 'enabled' : 'disabled'}');
                },
              ),
            ],
          ),
        ),
        noteBox(
          Icons.shield_outlined,
          'You choose what to share',
          'Consents and check-ins can be changed any time in Profile.',
          blue,
          blueSoft,
        ),
      ],
    );
  }
}

class AppScreen extends StatelessWidget {
  const AppScreen({
    super.key,
    this.header,
    this.footer,
    this.tab,
    required this.children,
  });

  final Widget? header;
  final Widget? footer;
  final int? tab; // selected bottom tab; null means no tab bar
  final List<Widget> children;

  void openTab(BuildContext context, int index, String label) {
    debugPrint('$label tab clicked');
    if (index == tab) return;
    if (index == 0) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const Page3()),
      );
    } else if (index == 3) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const Page10()),
      );
    } else {
      say(context, '$label: demo only, no screen in the design');
    }
  }

  @override
  Widget build(BuildContext context) {
    const icons = [
      Icons.home_outlined,
      Icons.description_outlined,
      Icons.chat_bubble_outline,
      Icons.person_outline,
    ];
    const labels = ['Home', 'Health record', 'Assistant', 'Profile'];
    final top = header == null ? bg : Colors.white;
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: top,
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
              child: Row(
                children: [
                  txt('9:41', bold: true, size: 13),
                  const Spacer(),
                  txt('5G  ❙❙❙  100%', bold: true, size: 11),
                ],
              ),
            ),
            if (header != null)
              Container(
                width: double.infinity,
                color: Colors.white,
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                child: header,
              ),
            const Divider(color: border, height: 1),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  for (final w in children)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: w,
                    ),
                ],
              ),
            ),
            if (footer != null)
              Container(
                width: double.infinity,
                color: Colors.white,
                padding: const EdgeInsets.all(14),
                child: footer,
              ),
            if (tab != null)
              Container(
                color: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  children: [
                    for (int i = 0; i < 4; i++)
                      Expanded(
                        child: tap(
                          () => openTab(context, i, labels[i]),
                          Column(
                            children: [
                              Icon(icons[i], color: i == tab ? teal : muted),
                              txt(
                                labels[i],
                                color: i == tab ? teal : muted,
                                bold: i == tab,
                                size: 11,
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

const teal = Color(0xFF0B7A75);

const muted = Color(0xFF4A5D66);

const border = Color(0xFFDCE4E7);

const bg = Color(0xFFF5F8F9);

const blue = Color(0xFF235F9E);

const blueSoft = Color(0xFFE9F1FA);

Widget txt(
  String text, {
  Color color = ink,
  double size = 15,
  bool bold = false,
}) {
  return Text(
    text,
    style: TextStyle(
      color: color,
      fontSize: size,
      fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
    ),
  );
}

Widget box({
  required Widget child,
  Color line = border,
  Color fill = Colors.white,
}) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(14),
    decoration: outline(line, fill: fill),
    child: child,
  );
}

Widget noteBox(
  IconData icon,
  String title,
  String message,
  Color color,
  Color fill,
) {
  return box(
    line: color,
    fill: fill,
    child: Row(
      children: [
        Icon(icon, color: color),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              txt(title, color: color, bold: true, size: 14),
              txt(message, size: 12.5),
            ],
          ),
        ),
      ],
    ),
  );
}

// Prints in the terminal and shows a SnackBar.
void say(BuildContext context, String message) {
  debugPrint(message);
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 1)),
    );
}

Widget tap(VoidCallback onTap, Widget child) {
  return GestureDetector(
    behavior: HitTestBehavior.opaque,
    onTap: onTap,
    child: child,
  );
}

Widget button(String label, VoidCallback onTap, {bool filled = true}) {
  return SizedBox(
    width: double.infinity,
    height: 48,
    child: ElevatedButton(
      onPressed: () {
        debugPrint('$label button clicked');
        onTap();
      },
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: filled ? teal : Colors.white,
        side: BorderSide(color: filled ? teal : border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      child: txt(label, color: filled ? Colors.white : ink, bold: true),
    ),
  );
}

Widget setting(
  IconData icon,
  String title,
  String sub,
  bool value,
  ValueChanged<bool> onChanged,
) {
  return Row(
    children: [
      circle(icon, teal, tealSoft),
      const SizedBox(width: 12),
      Expanded(child: twoLines(title, sub)),
      const SizedBox(width: 8),
      Switch(
        value: value,
        onChanged: onChanged,
        activeTrackColor: teal,
        thumbColor: const WidgetStatePropertyAll(Colors.white),
      ),
    ],
  );
}

Widget header(
  String eyebrow,
  String title, {
  String? sub,
  VoidCallback? onBack,
}) {
  final back = onBack != null;
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: EdgeInsets.only(left: back ? 30 : 0),
        child: txt(eyebrow, color: teal, bold: true, size: 12),
      ),
      Row(
        children: [
          if (onBack != null)
            tap(
              onBack,
              const Padding(
                padding: EdgeInsets.only(right: 6),
                child: Icon(Icons.chevron_left, color: ink),
              ),
            ),
          Expanded(child: txt(title, bold: true, size: 21)),
        ],
      ),
      if (sub != null)
        Padding(
          padding: EdgeInsets.only(left: back ? 30 : 0),
          child: txt(sub, color: muted, size: 12.5),
        ),
    ],
  );
}

const tealSoft = Color(0xFFE6F4F2);

const ink = Color(0xFF0F1F29);

Widget twoLines(String title, String sub, {bool bold = false}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      txt(title, bold: bold),
      txt(sub, color: muted, size: 12.5),
    ],
  );
}

BoxDecoration outline(
  Color line, {
  Color fill = Colors.white,
  double width = 1,
}) {
  return BoxDecoration(
    color: fill,
    borderRadius: BorderRadius.circular(14),
    border: Border.all(color: line, width: width),
  );
}

Widget circle(IconData icon, Color color, Color fill) {
  return CircleAvatar(
    radius: 18,
    backgroundColor: fill,
    child: Icon(icon, color: color, size: 20),
  );
}
