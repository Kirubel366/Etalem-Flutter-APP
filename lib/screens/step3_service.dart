import 'package:flutter/material.dart';
import '../models/answers.dart';
import '../theme/app_theme.dart';
import '../widgets/step_scaffold.dart';

class Step3Service extends StatefulWidget {
  const Step3Service({
    super.key,
    required this.answers,
    required this.onContinue,
    required this.onBack,
  });

  final EtalemAnswers answers;
  final VoidCallback onContinue;
  final VoidCallback onBack;

  @override
  State<Step3Service> createState() => _Step3ServiceState();
}

class _Step3ServiceState extends State<Step3Service> {
  static const _options = [
    (
      type: ServiceType.cooking,
      icon: Icons.restaurant_menu,
      desc: 'Delicious, home-cooked meals — made your way.'
    ),
    (
      type: ServiceType.cleaning,
      icon: Icons.cleaning_services,
      desc: 'A spotless home, on a schedule that suits you.'
    ),
    (
      type: ServiceType.cookingCleaning,
      icon: Icons.restaurant_outlined,
      desc: 'Both, handled by one trusted Etalem.'
    ),
    (
      type: ServiceType.babysitting,
      icon: Icons.favorite_border,
      desc: 'Caring, reliable support for your little ones.'
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final selected = widget.answers.service;
    return StepScaffold(
      stepNumber: 3,
      totalSteps: 11,
      onBack: widget.onBack,
      title: 'Which Etalem service\nwould you like to book?',
      body: Column(
        children: _options.map((o) {
          final isSelected = selected == o.type;
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: InkWell(
              onTap: () {
                widget.answers.update(() => widget.answers.service = o.type);
              },
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primaryLight : Colors.white,
                  border: Border.all(
                    color:
                        isSelected ? AppColors.primary : AppColors.border,
                    width: isSelected ? 1.4 : 1,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(o.icon, color: AppColors.primary, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            o.type.label,
                            style: const TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            o.desc,
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: AppColors.textMuted,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
      primaryLabel: 'Continue',
      onPrimaryPressed: selected != null ? widget.onContinue : null,
    );
  }
}
