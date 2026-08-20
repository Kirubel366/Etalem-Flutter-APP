import 'package:flutter/material.dart';
import '../models/answers.dart';
import '../widgets/form_inputs.dart';
import '../widgets/step_scaffold.dart';

class Step6Frequency extends StatelessWidget {
  const Step6Frequency({
    super.key,
    required this.answers,
    required this.onContinue,
    required this.onBack,
  });

  final EtalemAnswers answers;
  final VoidCallback onContinue;
  final VoidCallback onBack;

  static const _options = [
    'One-time visit',
    '1 time / week',
    '2 times / week',
    '3 times / week',
    '4 times / week',
    '5 times / week',
    '6 times / week',
  ];

  @override
  Widget build(BuildContext context) {
    return StepScaffold(
      stepNumber: 6,
      totalSteps: 11,
      onBack: onBack,
      title: 'How often would you\nlike your Etalem to come?',
      body: Column(
        children: _options
            .map((o) => OptionTile(
                  label: o,
                  selected: answers.frequency == o,
                  onTap: () => answers.update(() => answers.frequency = o),
                ))
            .toList(),
      ),
      primaryLabel: 'Continue',
      onPrimaryPressed: answers.frequency != null ? onContinue : null,
    );
  }
}
