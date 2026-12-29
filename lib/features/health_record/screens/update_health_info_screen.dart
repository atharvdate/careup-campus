import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/info_banner.dart';
import '../../../core/widgets/primary_footer_button.dart';
import '../../../core/widgets/screen_header.dart';
import 'my_updates_screen.dart';

class UpdateHealthInfoScreen extends StatefulWidget {
  const UpdateHealthInfoScreen({super.key});

  @override
  State<UpdateHealthInfoScreen> createState() => _UpdateHealthInfoScreenState();
}

class _UpdateHealthInfoScreenState extends State<UpdateHealthInfoScreen> {
  final TextEditingController _whatChangedController = TextEditingController();
  final TextEditingController _detailsController = TextEditingController();
  final TextEditingController _medicineController = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  String? _attachedFileName;

  @override
  void dispose() {
    _whatChangedController.dispose();
    _detailsController.dispose();
    _medicineController.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? file = await _picker.pickImage(
        source: source,
        imageQuality: 85,
      );
      if (file != null && mounted) {
        setState(() {
          _attachedFileName = file.name;
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Could not open picker: $e')));
      }
    }
  }

  void _openFilePickerSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.borderGray,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  "Upload doctor's report",
                  style: AppTextStyles.sectionTitle(),
                ),
                const SizedBox(height: 4),
                Text(
                  'Use your device camera or choose a report image',
                  style: AppTextStyles.caption(color: AppColors.mutedText),
                ),
                const SizedBox(height: 16),
                _FileOptionTile(
                  icon: Icons.camera_alt_outlined,
                  title: 'Take a photo with camera',
                  subtitle: 'Open device camera to capture report',
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _pickImage(ImageSource.camera);
                  },
                ),
                const SizedBox(height: 10),
                _FileOptionTile(
                  icon: Icons.photo_library_outlined,
                  title: 'Choose from device gallery / files',
                  subtitle: 'Select an existing report photo or scan',
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _pickImage(ImageSource.gallery);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasFile = _attachedFileName != null;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(
              eyebrow: 'OMAR KHALID',
              title: 'Update health info',
              subtitle: 'The school nurse reviews changes',
              onBack: () => Navigator.pop(context),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _EditableFieldGroup(
                    label: 'What changed?',
                    hintText: 'New regular medicine',
                    controller: _whatChangedController,
                  ),
                  const SizedBox(height: 14),
                  _EditableFieldGroup(
                    label: 'Details',
                    hintText: 'Hay fever — cetirizine 10 mg daily',
                    controller: _detailsController,
                  ),
                  const SizedBox(height: 14),
                  _EditableFieldGroup(
                    label: 'Regular medicine (optional)',
                    hintText: 'Cetirizine',
                    controller: _medicineController,
                  ),
                  const SizedBox(height: 14),
                  Material(
                    color: hasFile ? AppColors.softTeal : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    child: InkWell(
                      onTap: _openFilePickerSheet,
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          vertical: 20,
                          horizontal: 16,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: hasFile
                                ? AppColors.primaryTeal
                                : AppColors.borderGray,
                            width: hasFile ? 1.5 : 1,
                          ),
                        ),
                        child: Column(
                          children: [
                            if (hasFile) ...[
                              const Icon(
                                Icons.check_circle_outline_rounded,
                                size: 26,
                                color: AppColors.primaryTeal,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                _attachedFileName!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textHeightBehavior: AppTextStyles.tightHeight,
                                style: AppTextStyles.cardTitle(
                                  color: AppColors.primaryTeal,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Tap to replace file',
                                style: AppTextStyles.caption(
                                  color: AppColors.mutedText,
                                ),
                              ),
                            ] else ...[
                              const AppIcon(
                                type: AppIconType.camera,
                                size: 24,
                                color: AppColors.primaryTeal,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Upload doctor’s report',
                                textHeightBehavior: AppTextStyles.tightHeight,
                                style: AppTextStyles.cardTitle(
                                  color: AppColors.primaryTeal,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  const InfoBanner(
                    icon: AppIconType.shield,
                    title: 'Nurse checks first',
                    body:
                        'It will show as an alert to responders once verified.',
                  ),
                ],
              ),
            ),
            PrimaryFooterButton(
              label: 'Submit for review',
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const MyUpdatesScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _EditableFieldGroup extends StatelessWidget {
  final String label;
  final String hintText;
  final TextEditingController controller;

  const _EditableFieldGroup({
    required this.label,
    required this.hintText,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          textHeightBehavior: AppTextStyles.tightHeight,
          style: AppTextStyles.caption(color: AppColors.mutedText)
              .copyWith(fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          style: AppTextStyles.body(color: AppColors.darkText),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: AppTextStyles.body(color: AppColors.mutedText),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.borderGray),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: AppColors.primaryTeal,
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _FileOptionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  const _FileOptionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.canvasBg,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.borderGray),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  color: AppColors.softTeal,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: AppColors.primaryTeal, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTextStyles.cardTitle()),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: AppTextStyles.caption(color: AppColors.mutedText),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.mutedText,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
