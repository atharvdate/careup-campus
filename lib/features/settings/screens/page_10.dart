import 'package:flutter/material.dart';
import 'page_3.dart' show Page3;
import 'page_9.dart' show Page9;

class Page10 extends StatelessWidget {
  const Page10({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScreen(
      header: header(
        'NOURA KHALID',
        'Profile',
        sub: 'Signed in with mobile OTP',
      ),
      tab: 3,
      children: [
        box(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              txt('ACCOUNT', color: muted, bold: true, size: 12),
              item(
                context,
                Icons.person_outline,
                'Linked children',
                value: '2',
              ),
              item(
                context,
                Icons.notifications_none,
                'Notifications',
                value: 'Push + SMS',
              ),
              item(context, Icons.language, 'Language', value: 'English'),
              item(
                context,
                Icons.lock_outline,
                'Quick unlock',
                value: 'Face ID',
                last: true,
              ),
            ],
          ),
        ),
        box(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              txt('MORE', color: muted, bold: true, size: 12),
              item(context, Icons.shield_outlined, 'Privacy & my data'),
              item(context, Icons.help_outline, 'Help & support'),
              item(context, Icons.logout, 'Sign out', color: red, last: true),
            ],
          ),
        ),
      ],
    );
  }
}

Widget item(
  BuildContext context,
  IconData icon,
  String label, {
  String value = '',
  Color? color,
  bool last = false,
}) {
  return Column(
    children: [
      tap(
        () {
          if (label == 'Sign out') {
            debugPrint('Sign out clicked');
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const Page9()),
              (route) => false,
            );
          } else {
            say(context, '$label clicked (demo)');
          }
        },
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            children: [
              Icon(icon, color: color ?? teal, size: 20),
              const SizedBox(width: 12),
              Expanded(child: txt(label, color: color ?? ink)),
              txt(value, color: muted, size: 13),
              const Icon(Icons.chevron_right, color: muted, size: 18),
            ],
          ),
        ),
      ),
      if (!last) const Divider(color: border, height: 1),
    ],
  );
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

const ink = Color(0xFF0F1F29);

const muted = Color(0xFF4A5D66);

const border = Color(0xFFDCE4E7);

const bg = Color(0xFFF5F8F9);

const red = Color(0xFFC23B32);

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
