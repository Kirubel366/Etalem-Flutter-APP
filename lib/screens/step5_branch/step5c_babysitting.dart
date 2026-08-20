import 'package:flutter/material.dart';
import '../../models/answers.dart';
import '../../widgets/form_inputs.dart';
import '../../widgets/step_scaffold.dart';

class Step5cBabysitting extends StatelessWidget {
  const Step5cBabysitting({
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
    final a = answers;
    return StepScaffold(
      stepNumber: 5,
      totalSteps: 11,
      onBack: onBack,
      title: 'Tell us about\nyour little one(s).',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const FieldLabel('How many children need care?'),
          CounterStepper(
            value: a.childCount,
            onChanged: (v) => a.update(() => a.childCount = v),
          ),
          const SizedBox(height: 20),
          const FieldLabel("What is your child's age group?"),
          ...ChildAgeGroup.values.map((g) {
            return OptionTile(
              label: g.label,
              selected: a.childAgeGroup == g,
              onTap: () => a.update(() => a.childAgeGroup = g),
            );
          }),
          const SizedBox(height: 4),
          const Text(
            'Different ages per child? We may need to ask this again per child.',
            style: TextStyle(fontSize: 11.5, color: Color(0xFF9A9AA1)),
          ),
        ],
      ),
      primaryLabel: 'Continue',
      onPrimaryPressed: a.childAgeGroup != null ? onContinue : null,
    );
  }
}
