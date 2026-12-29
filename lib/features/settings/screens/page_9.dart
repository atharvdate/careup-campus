import 'package:flutter/material.dart';
import 'page_3.dart' show Page3;
import 'page_8.dart' show Page8;
import 'page_10.dart' show Page10;

class Page9 extends StatefulWidget {
  const Page9({super.key});

  @override
  State<Page9> createState() => _Page9State();
}

class _Page9State extends State<Page9> {
  bool parent = true;

  void select(bool isParent) {
    setState(() => parent = isParent);
    debugPrint(
      isParent ? 'Parent role selected' : 'School staff role selected',
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScreen(
      footer: Column(
        children: [
          button('Continue', () {
            if (parent) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Page8()),
              );
            } else {
              say(context, 'Staff sign-in is not part of this prototype');
            }
          }),
          const SizedBox(height: 12),
          tap(
            () => say(context, 'Language change is a demo'),
            txt(
              'Language: English · \u0627\u0644\u0639\u0631\u0628\u064A\u0629',
              color: muted,
              size: 12,
            ),
          ),
        ],
      ),
      children: [
        const SizedBox(height: 20),
        const Center(
          child: CircleAvatar(
            radius: 44,
            backgroundColor: teal,
            child: Icon(Icons.favorite_border, color: Colors.white, size: 36),
          ),
        ),
        Column(
          children: [
            txt('careup Campus', bold: true, size: 26),
            txt('School health & medical incidents', color: muted, size: 13),
          ],
        ),
        txt('SIGN IN AS', color: muted, size: 12),
        tap(
          () => select(false),
          box(
            line: parent ? border : teal,
            fill: parent ? Colors.white : tealSoft,
            child: role(
              Icons.shield_outlined,
              'School staff',
              'Guard, nurse, teacher, principal',
              !parent,
            ),
          ),
        ),
        tap(
          () => select(true),
          box(
            line: parent ? teal : border,
            fill: parent ? tealSoft : Colors.white,
            child: role(
              Icons.person_outline,
              'Parent / guardian',
              'See your children’s health and alerts',
              parent,
            ),
          ),
        ),
      ],
    );
  }
}

Widget role(IconData icon, String title, String sub, bool selected) {
  return Row(
    children: [
      circle(icon, selected ? Colors.white : teal, selected ? teal : tealSoft),
      const SizedBox(width: 12),
      Expanded(child: twoLines(title, sub, bold: true)),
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

const tealSoft = Color(0xFFE6F4F2);

const muted = Color(0xFF4A5D66);

const border = Color(0xFFDCE4E7);

const bg = Color(0xFFF5F8F9);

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

Widget twoLines(String title, String sub, {bool bold = false}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      txt(title, bold: bold),
      txt(sub, color: muted, size: 12.5),
    ],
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

Widget circle(IconData icon, Color color, Color fill) {
  return CircleAvatar(
    radius: 18,
    backgroundColor: fill,
    child: Icon(icon, color: color, size: 20),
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

const ink = Color(0xFF0F1F29);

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
