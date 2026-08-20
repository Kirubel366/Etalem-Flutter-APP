import 'package:flutter/material.dart';
import '../../models/answers.dart';
import '../../widgets/form_inputs.dart';
import '../../widgets/step_scaffold.dart';

class Step5aCooking extends StatefulWidget {
  const Step5aCooking({
    super.key,
    required this.answers,
    required this.onContinue,
    required this.onBack,
  });

  final EtalemAnswers answers;
  final VoidCallback onContinue;
  final VoidCallback onBack;

  @override
  State<Step5aCooking> createState() => _Step5aCookingState();
}

class _Step5aCookingState extends State<Step5aCooking> {
  static const _cuisines = [
    'Ethiopian',
    'Italian',
    'Indian',
    'Chinese',
    'International Mix',
    'Other',
  ];

  late final TextEditingController _otherCtrl =
      TextEditingController(text: widget.answers.otherCuisine);

  @override
  Widget build(BuildContext context) {
    final a = widget.answers;
    final showOther = a.cuisines.contains('Other');
    return StepScaffold(
      stepNumber: 5,
      totalSteps: 11,
      onBack: widget.onBack,
      title: 'Tell us about your\ncooking needs.',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const FieldLabel('How many people will you regularly cook for?'),
          CounterStepper(
            value: a.cookingHouseholdSize,
            onChanged: (v) =>
                a.update(() => a.cookingHouseholdSize = v),
          ),
          const SizedBox(height: 20),
          const FieldLabel('Is there a specific cuisine your family prefers?'),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _cuisines.map((c) {
              final selected = a.cuisines.contains(c);
              return SelectChip(
                label: c,
                selected: selected,
                onTap: () => a.update(() {
                  if (selected) {
                    a.cuisines.remove(c);
                  } else {
                    a.cuisines.add(c);
                  }
                }),
              );
            }).toList(),
          ),
          if (showOther) ...[
            const SizedBox(height: 14),
            AppTextField(
              hint: 'Tell us the cuisine you have in mind',
              controller: _otherCtrl,
              onChanged: (v) => a.otherCuisine = v,
            ),
          ],
        ],
      ),
      primaryLabel: 'Continue',
      onPrimaryPressed: a.cookingHouseholdSize > 0 ? widget.onContinue : null,
    );
  }
}
