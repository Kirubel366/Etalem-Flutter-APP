import 'package:flutter/material.dart';
import '../models/answers.dart';
import '../theme/app_theme.dart';
import '../widgets/step_scaffold.dart';

class Step4Transition extends StatelessWidget {
  const Step4Transition({
    super.key,
    required this.answers,
    required this.onContinue,
    required this.onBack,
  });

  final EtalemAnswers answers;
  final VoidCallback onContinue;
  final VoidCallback onBack;

  String get _needsCopy {
    switch (answers.service) {
      case ServiceType.cooking:
        return 'cooking needs';
      case ServiceType.cleaning:
        return 'cleaning needs';
      case ServiceType.cookingCleaning:
        return 'cooking & cleaning needs';
      case ServiceType.babysitting:
        return 'childcare needs';
      case null:
        return 'needs';
    }
  }

  @override
  Widget build(BuildContext context) {
    return StepScaffold(
      stepNumber: 4,
      totalSteps: 11,
      onBack: onBack,
      title: '',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${answers.service?.label ?? ''} selected',
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Good! To find the right\nmatch, tell us a bit more.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Just a few quick questions about your $_needsCopy — it takes less than a minute.',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13.5,
              color: AppColors.textSecondary,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
      primaryLabel: 'Continue',
      onPrimaryPressed: onContinue,
    );
  }
}
