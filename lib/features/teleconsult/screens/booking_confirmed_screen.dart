import 'package:flutter/material.dart';

import '../../../core/state/consult_booking_store.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/screen_header.dart';
import '../../../core/widgets/secondary_outline_button.dart';
import '../widgets/booking_details_card.dart';
import '../widgets/reminder_toggle_card.dart';

class BookingConfirmedScreen extends StatefulWidget {
  final String childName;
  final String reason;
  final String timeSlot;

  const BookingConfirmedScreen({
    super.key,
    required this.childName,
    required this.reason,
    required this.timeSlot,
  });

  @override
  State<BookingConfirmedScreen> createState() => _BookingConfirmedScreenState();
}

class _BookingConfirmedScreenState extends State<BookingConfirmedScreen> {
  bool _reminderEnabled = true;

  String get _reminderTime {
    final parts = widget.timeSlot.split(':');
    if (parts.length != 2) return '16:50';
    final hour = int.tryParse(parts[0]) ?? 17;
    final minute = int.tryParse(parts[1]) ?? 0;
    final totalMinutes = hour * 60 + minute - 10;
    final remHour = (totalMinutes ~/ 60).toString().padLeft(2, '0');
    final remMin = (totalMinutes % 60).toString().padLeft(2, '0');
    return '$remHour:$remMin';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(
              eyebrow: 'TELECONSULT',
              title: 'You’re booked',
              onBack: () => Navigator.pop(context),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.softTeal,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.primaryTeal),
                    ),
                    child: Row(
                      children: [
                        const AppIcon(
                          type: AppIconType.check,
                          color: AppColors.primaryTeal,
                          size: 22,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Today ${widget.timeSlot}',
                                textHeightBehavior: AppTextStyles.tightHeight,
                                style: AppTextStyles.bannerTitle(
                                  color: AppColors.primaryTeal,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                'Dr. Sara Al-Mutairi · Paediatrics',
                                textHeightBehavior: AppTextStyles.tightHeight,
                                style: AppTextStyles.caption(
                                  color: AppColors.darkText,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  BookingDetailsCard(
                    childName: widget.childName,
                    reason: widget.reason,
                    joinNote: 'From this app, 5 min before',
                  ),
                  const SizedBox(height: 12),
                  ReminderToggleCard(
                    title: 'Remind me at $_reminderTime',
                    subtitle: 'Push notification',
                    value: _reminderEnabled,
                    onChanged: (val) => setState(() => _reminderEnabled = val),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: AppColors.borderGray)),
              ),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryTeal,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () =>
                          Navigator.popUntil(context, (route) => route.isFirst),
                      child: Text(
                        'Back to home',
                        style: AppTextStyles.button(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SecondaryOutlineButton(
                    label: 'Cancel booking',
                    onPressed: () {
                      ConsultBookingStore.clearBooking();
                      Navigator.pop(context);
                    },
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
