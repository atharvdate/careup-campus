import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/secondary_outline_button.dart';
import 'link_children_screen.dart';

class VerifyOtpScreen extends StatefulWidget {
  final String phoneNumber;

  const VerifyOtpScreen({super.key, required this.phoneNumber});

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final List<TextEditingController> _controllers = List.generate(
    6,
    (index) => TextEditingController(
      text: index == 0
          ? '4'
          : index == 1
          ? '8'
          : index == 2
          ? '2'
          : '',
    ),
  );
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  bool _hasError = false;
  int _triesLeft = 2;
  int _activeIndex = 3;

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < 6; i++) {
      _focusNodes[i].addListener(() {
        if (_focusNodes[i].hasFocus && mounted) {
          setState(() => _activeIndex = i);
        }
      });
    }
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  String get _enteredCode => _controllers.map((c) => c.text).join();

  void _handleVerify() {
    final code = _enteredCode;
    if (code.length < 6 || code == '482901') {
      setState(() {
        _hasError = true;
        if (_triesLeft > 1) _triesLeft--;
      });
      return;
    }

    setState(() => _hasError = false);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const LinkChildrenScreen()),
    );
  }

  void _handleTryAgain() {
    setState(() {
      _hasError = false;
      _activeIndex = 0;
      for (int i = 0; i < 6; i++) {
        _controllers[i].clear();
      }
    });
    _focusNodes[0].requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: AppColors.canvasBg,
        body: SafeArea(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  border: Border(
                    bottom: BorderSide(color: AppColors.borderGray),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      borderRadius: BorderRadius.circular(8),
                      child: const SizedBox(
                        width: 24,
                        height: 24,
                        child: Icon(
                          Icons.chevron_left_rounded,
                          size: 24,
                          color: Color(0xFF0F2530),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'VERIFY',
                            style:
                                AppTextStyles.eyebrow(
                                  color: const Color(0xFF0B7A75),
                                ).copyWith(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.72,
                                  height: 1.25,
                                ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Enter the 6-digit code',
                            style: AppTextStyles.pageTitle().copyWith(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              height: 1.2,
                              color: const Color(0xFF0F2530),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Sent by SMS to ${widget.phoneNumber}',
                            style:
                                AppTextStyles.caption(
                                  color: const Color(0xFF5B6F78),
                                ).copyWith(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                  height: 1.35,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 20,
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(6, (index) {
                          final isFilled = _controllers[index].text.isNotEmpty;
                          final isCurrent = _activeIndex == index;
                          return Padding(
                            padding: EdgeInsets.only(right: index < 5 ? 8 : 0),
                            child: SizedBox(
                              width: 46,
                              height: 56,
                              child: TextField(
                                controller: _controllers[index],
                                focusNode: _focusNodes[index],
                                textAlign: TextAlign.center,
                                textAlignVertical: TextAlignVertical.center,
                                keyboardType: TextInputType.number,
                                maxLength: 1,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                ],
                                style: AppTextStyles.pageTitle().copyWith(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                  height: 29 / 24,
                                  color: const Color(0xFF0F2530),
                                ),
                                decoration: InputDecoration(
                                  counterText: '',
                                  isCollapsed: true,
                                  contentPadding: const EdgeInsets.symmetric(
                                    vertical: 13.5,
                                  ),
                                  filled: true,
                                  fillColor: Colors.white,
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: _hasError
                                          ? AppColors.alertOrange
                                          : isCurrent
                                          ? const Color(0xFF0B7A75)
                                          : isFilled
                                          ? const Color(0xFF0F2530)
                                          : AppColors.borderGray,
                                      width: isCurrent ? 2.0 : 1.0,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: const BorderSide(
                                      color: Color(0xFF0B7A75),
                                      width: 2.0,
                                    ),
                                  ),
                                ),
                                onChanged: (value) {
                                  setState(() => _hasError = false);
                                  if (value.isNotEmpty && index < 5) {
                                    _focusNodes[index + 1].requestFocus();
                                  } else if (value.isEmpty && index > 0) {
                                    _focusNodes[index - 1].requestFocus();
                                  }
                                },
                              ),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 16),
                      if (_hasError) ...[
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFDEDED),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFE57373)),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(top: 2),
                                child: Icon(
                                  Icons.warning_amber_rounded,
                                  color: Color(0xFFD32F2F),
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "That code didn't work",
                                      style: AppTextStyles.cardTitle(
                                        color: const Color(0xFFD32F2F),
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      'Check the SMS and try again. $_triesLeft tries left.',
                                      style: AppTextStyles.caption(
                                        color: AppColors.darkText,
                                      ).copyWith(fontSize: 13),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                      ],
                      Text(
                        _hasError
                            ? 'Resend code in 0:12'
                            : 'Resend code in 0:42',
                        style: AppTextStyles.caption(color: AppColors.mutedText)
                            .copyWith(fontSize: 13),
                      ),
                      if (!_hasError) ...[
                        const SizedBox(height: 18),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEFF5FC),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: const Color(0xFF6B9BD2),
                              width: 1.2,
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(top: 1),
                                child: Icon(
                                  Icons.chat_bubble_outline_rounded,
                                  color: Color(0xFF1976D2),
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Didn't get it?",
                                      style: AppTextStyles.cardTitle(
                                        color: const Color(0xFF1565C0),
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      "Check the number registered with your child's school.",
                                      style: AppTextStyles.caption(
                                        color: AppColors.darkText,
                                      ).copyWith(fontSize: 13, height: 1.35),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  border: Border(top: BorderSide(color: AppColors.borderGray)),
                ),
                child: _hasError
                    ? Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: ElevatedButton(
                              onPressed: _handleTryAgain,
                              child: const Text('Try again'),
                            ),
                          ),
                          const SizedBox(height: 10),
                          SecondaryOutlineButton(
                            label: 'Resend code',
                            onPressed: _handleTryAgain,
                          ),
                        ],
                      )
                    : SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: _handleVerify,
                          child: const Text('Verify'),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
