import 'package:flutter/material.dart';
import '../models/answers.dart';
import '../widgets/form_inputs.dart';
import '../widgets/step_scaffold.dart';

class Step8Location extends StatefulWidget {
  const Step8Location({
    super.key,
    required this.answers,
    required this.onContinue,
    required this.onBack,
  });

  final EtalemAnswers answers;
  final VoidCallback onContinue;
  final VoidCallback onBack;

  @override
  State<Step8Location> createState() => _Step8LocationState();
}

class _Step8LocationState extends State<Step8Location> {
  late final TextEditingController _areaCtrl =
      TextEditingController(text: widget.answers.area);
  late final TextEditingController _landmarkCtrl =
      TextEditingController(text: widget.answers.landmark);

  @override
  Widget build(BuildContext context) {
    return StepScaffold(
      stepNumber: 8,
      totalSteps: 11,
      onBack: widget.onBack,
      title: 'Where in Addis\ndo you live?',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const FieldLabel('Your area'),
          AppTextField(
            hint: 'e.g. Bole, CMC, Old Airport...',
            controller: _areaCtrl,
            onChanged: (v) {
              widget.answers.area = v;
              setState(() {});
            },
          ),
          const SizedBox(height: 16),
          const FieldLabel('Nearest known landmark'),
          AppTextField(
            hint: 'e.g. near Friendship Building...',
            controller: _landmarkCtrl,
            onChanged: (v) {
              widget.answers.landmark = v;
              setState(() {});
            },
          ),
          const SizedBox(height: 14),
          const InfoBanner(
            icon: Icons.place_outlined,
            text:
                'This helps us check for a trusted Etalem near you. Your exact address is shared only with your assigned Etalem — never anyone else.',
          ),
        ],
      ),
      primaryLabel: 'Continue',
      onPrimaryPressed: _areaCtrl.text.trim().isNotEmpty &&
              _landmarkCtrl.text.trim().isNotEmpty
          ? widget.onContinue
          : null,
    );
  }
}
