import 'package:flutter/material.dart';
import '../models/answers.dart';
import '../widgets/form_inputs.dart';
import '../widgets/step_scaffold.dart';

class Step10Reach extends StatelessWidget {
  const Step10Reach({
    super.key,
    required this.answers,
    required this.onContinue,
    required this.onBack,
  });

  final EtalemAnswers answers;
  final VoidCallback onContinue;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return StepScaffold(
      stepNumber: 10,
      totalSteps: 11,
      onBack: onBack,
      title: 'How would you like\nus to reach you?',
      body: Column(
        children: ReachChannel.values
            .map((c) => OptionTile(
                  label: c.label,
                  selected: answers.reachPreference == c,
                  onTap: () =>
                      answers.update(() => answers.reachPreference = c),
                ))
            .toList(),
      ),
      primaryLabel: 'Continue',
      onPrimaryPressed: answers.reachPreference != null ? onContinue : null,
    );
  }
}
