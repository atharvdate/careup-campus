import 'package:flutter/material.dart';

import '../../../core/state/consult_booking_store.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/primary_footer_button.dart';
import '../../../core/widgets/screen_header.dart';
import '../widgets/selectable_pill.dart';
import '../widgets/time_slot_button.dart';
import 'booking_confirmed_screen.dart';

class BookTeleconsultScreen extends StatefulWidget {
  const BookTeleconsultScreen({super.key});

  @override
  State<BookTeleconsultScreen> createState() => _BookTeleconsultScreenState();
}

class _BookTeleconsultScreenState extends State<BookTeleconsultScreen> {
  String _selectedChild = 'Omar';
  String _selectedReason = 'Asthma review';
  String _selectedTime = '17:00';

  final List<String> _children = ['Omar', 'Lama'];
  final List<String> _reasons = [
    'Follow-up',
    'Asthma review',
    'Skin / allergy',
    'Other',
  ];
  final List<String> _slots = [
    '16:00',
    '16:30',
    '17:00',
    '17:30',
    '18:00',
    '18:30',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(
              eyebrow: 'TELECONSULT',
              title: 'Book a doctor',
              subtitle: 'Video call with a licensed paediatrician',
              onBack: () => Navigator.pop(context),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Text(
                    'FOR',
                    textHeightBehavior: AppTextStyles.tightHeight,
                    style: AppTextStyles.eyebrow(color: AppColors.mutedText),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _children.map((child) {
                      return SelectablePill(
                        label: child,
                        isSelected: _selectedChild == child,
                        onTap: () => setState(() => _selectedChild = child),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'REASON',
                    textHeightBehavior: AppTextStyles.tightHeight,
                    style: AppTextStyles.eyebrow(color: AppColors.mutedText),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _reasons.map((reason) {
                      return SelectablePill(
                        label: reason,
                        isSelected: _selectedReason == reason,
                        onTap: () => setState(() => _selectedReason = reason),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'TODAY, 9 NOV',
                    textHeightBehavior: AppTextStyles.tightHeight,
                    style: AppTextStyles.eyebrow(color: AppColors.mutedText),
                  ),
                  const SizedBox(height: 8),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                          mainAxisExtent: 46,
                        ),
                    itemCount: _slots.length,
                    itemBuilder: (context, index) {
                      final slot = _slots[index];
                      return TimeSlotButton(
                        time: slot,
                        isSelected: _selectedTime == slot,
                        onTap: () => setState(() => _selectedTime = slot),
                      );
                    },
                  ),
                ],
              ),
            ),
            PrimaryFooterButton(
              label: 'Book $_selectedTime',
              onPressed: () {
                final fullChildName = _selectedChild == 'Omar'
                    ? 'Omar Khalid'
                    : 'Lama Khalid';
                ConsultBookingStore.setBooking(
                  ConsultBooking(
                    childName: fullChildName,
                    reason: _selectedReason,
                    timeSlot: _selectedTime,
                  ),
                );
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BookingConfirmedScreen(
                      childName: fullChildName,
                      reason: _selectedReason,
                      timeSlot: _selectedTime,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
