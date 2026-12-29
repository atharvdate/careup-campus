import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'page_2.dart' show Page2;
import 'page_3.dart' show Page3;
import 'page_6.dart' show Page6;
import 'page_8.dart' show Page8;
import 'page_10.dart' show Page10;

class Page7 extends StatefulWidget {
  const Page7({super.key});

  @override
  State<Page7> createState() => _Page7State();
}

class _Page7State extends State<Page7> {
  final code = TextEditingController();

  @override
  void dispose() {
    code.dispose();
    super.dispose();
  }

  void verify() {
    debugPrint('OTP length: ${code.text.length}');
    if (code.text.length == 6) {
      say(context, 'OTP verification successful (demo)');
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const Page6()),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const Page2()),
      );
    }
  }

  void resend() {
    setState(() => code.clear());
    debugPrint('Resend code clicked');
  }

  @override
  Widget build(BuildContext context) {
    return AppScreen(
      header: header(
        'VERIFY',
        'Enter the 6-digit code',
        sub: 'Sent by SMS to +966 5•• ••• 214',
        onBack: () => goBack(context),
      ),
      footer: button('Verify', verify),
      children: [
        otp(code, (value) {
          setState(() => debugPrint('OTP field edited'));
          if (value.length == 6) debugPrint('OTP entered');
        }),
        tap(
          resend,
          Center(child: txt('Resend code in 0:42', color: muted, size: 13)),
        ),
        noteBox(
          Icons.chat_bubble_outline,
          'Didn’t get it?',
          'Check the number registered with your child’s school.',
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

void goBack(BuildContext context) {
  debugPrint('Back button clicked');
  if (Navigator.canPop(context)) Navigator.pop(context);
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

// Six boxes with an invisible TextField on top that receives the digits.
Widget otp(TextEditingController controller, ValueChanged<String> onChanged) {
  final code = controller.text;
  return Stack(
    children: [
      Row(
        children: [
          for (int i = 0; i < 6; i++)
            Expanded(
              child: Container(
                height: 54,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                alignment: Alignment.center,
                decoration: outline(
                  i < code.length ? ink : (i == code.length ? teal : border),
                  width: i == code.length ? 2 : 1,
                ),
                child: txt(
                  i < code.length ? code[i] : '',
                  bold: true,
                  size: 22,
                ),
              ),
            ),
        ],
      ),
      Positioned.fill(
        child: Opacity(
          opacity: 0,
          child: TextField(
            controller: controller,
            onChanged: onChanged,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(6),
            ],
          ),
        ),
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
