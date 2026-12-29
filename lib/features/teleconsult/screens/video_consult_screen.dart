import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/screen_header.dart';
import '../../health_record/screens/child_health_record_screen.dart';
import '../widgets/video_call_viewport.dart';

class VideoConsultScreen extends StatefulWidget {
  final String childFirstName;

  const VideoConsultScreen({super.key, required this.childFirstName});

  @override
  State<VideoConsultScreen> createState() => _VideoConsultScreenState();
}

class _VideoConsultScreenState extends State<VideoConsultScreen> {
  bool _isMuted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(
              eyebrow: 'LIVE · 06:40',
              title: 'Dr. Sara Al-Mutairi',
              subtitle: 'Paediatrics · with ${widget.childFirstName}',
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    VideoCallViewport(
                      selfLabel: 'You & ${widget.childFirstName}',
                      doctorLabel: 'Dr. Sara · Paediatrics',
                      isMuted: _isMuted,
                    ),
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.borderGray),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const CircleAvatar(
                                radius: 17,
                                backgroundColor: AppColors.softTeal,
                                child: AppIcon(
                                  type: AppIconType.file,
                                  size: 18,
                                  color: AppColors.primaryTeal,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Text(
                                'After the call',
                                textHeightBehavior: AppTextStyles.tightHeight,
                                style: AppTextStyles.sectionTitle(),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'The doctor’s notes and any prescription appear in ${widget.childFirstName}’s health record.',
                            textHeightBehavior: AppTextStyles.tightHeight,
                            style: AppTextStyles.body(
                              color: AppColors.mutedText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: AppColors.borderGray)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          backgroundColor: _isMuted
                              ? AppColors.softRed
                              : Colors.white,
                          side: BorderSide(
                            color: _isMuted
                                ? AppColors.criticalRed
                                : AppColors.borderGray,
                            width: 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () => setState(() => _isMuted = !_isMuted),
                        child: Text(
                          _isMuted ? 'Unmute' : 'Mute',
                          textHeightBehavior: AppTextStyles.tightHeight,
                          style: AppTextStyles.button(
                            color: _isMuted
                                ? AppColors.criticalRed
                                : AppColors.darkText,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: SizedBox(
                      height: 47,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.criticalRed,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () => Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const ChildHealthRecordScreen(),
                          ),
                          (route) => route.isFirst,
                        ),
                        child: Text(
                          'End call',
                          textHeightBehavior: AppTextStyles.tightHeight,
                          style: AppTextStyles.button(),
                        ),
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
