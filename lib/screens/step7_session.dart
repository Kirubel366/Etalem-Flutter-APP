import 'package:flutter/material.dart';
import '../models/answers.dart';
import '../widgets/form_inputs.dart';
import '../widgets/step_scaffold.dart';

class Step7Session extends StatelessWidget {
  const Step7Session({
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
      stepNumber: 7,
      totalSteps: 11,
      onBack: onBack,
      title: 'What time of\nday works best?',
      body: Column(
        children: [
          ...SessionType.values.map((s) => OptionTile(
                label: s.label,
                description: s.timeRange,
                selected: answers.sessionType == s,
                onTap: () => answers.update(() => answers.sessionType = s),
              )),
          const SizedBox(height: 6),
          const InfoBanner(
            icon: Icons.schedule,
            text:
                'Sessions run until the selected cutoff time above. If a session runs past this time, an extra-hour charge applies — we\'ll always let you know before it does.',
          ),
        ],
      ),
      primaryLabel: 'Continue',
      onPrimaryPressed: answers.sessionType != null ? onContinue : null,
    );
  }
}
