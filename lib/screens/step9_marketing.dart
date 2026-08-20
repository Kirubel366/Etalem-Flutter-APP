import 'package:flutter/material.dart';
import '../models/answers.dart';
import '../widgets/form_inputs.dart';
import '../widgets/step_scaffold.dart';

class Step9Marketing extends StatelessWidget {
  const Step9Marketing({
    super.key,
    required this.answers,
    required this.onContinue,
    required this.onBack,
  });

  final EtalemAnswers answers;
  final VoidCallback onContinue;
  final VoidCallback onBack;

  static const _options = [
    'Friends & Family',
    "I've used your service before",
    'Instagram',
    'TikTok',
    'LinkedIn',
  ];

  @override
  Widget build(BuildContext context) {
    return StepScaffold(
      stepNumber: 9,
      totalSteps: 11,
      onBack: onBack,
      title: 'How did you find Etalem?',
      body: Column(
        children: _options
            .map((o) => OptionTile(
                  label: o,
                  selected: answers.marketingChannel == o,
                  onTap: () =>
                      answers.update(() => answers.marketingChannel = o),
                ))
            .toList(),
      ),
      primaryLabel: 'Continue',
      onPrimaryPressed: answers.marketingChannel != null ? onContinue : null,
    );
  }
}
