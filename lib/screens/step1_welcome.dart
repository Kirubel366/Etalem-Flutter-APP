import 'package:flutter/material.dart';
import '../models/answers.dart';
import '../theme/app_theme.dart';
import '../widgets/form_inputs.dart';
import '../widgets/step_scaffold.dart';

class Step1Welcome extends StatefulWidget {
  const Step1Welcome({super.key, required this.answers, required this.onContinue});
  final EtalemAnswers answers;
  final VoidCallback onContinue;

  @override
  State<Step1Welcome> createState() => _Step1WelcomeState();
}

class _Step1WelcomeState extends State<Step1Welcome> {
  late final TextEditingController _nameCtrl =
      TextEditingController(text: widget.answers.fullName);
  late final TextEditingController _phoneCtrl =
      TextEditingController(text: widget.answers.phone);

  // Ethiopian mobile format: 9XX XXX XXX (9 digits total).
  bool get _valid =>
      _nameCtrl.text.trim().isNotEmpty &&
      RegExp(r'^9\d{8}$').hasMatch(_phoneCtrl.text.replaceAll(' ', ''));

  @override
  Widget build(BuildContext context) {
    return StepScaffold(
      stepNumber: 1,
      totalSteps: 11,
      headerBadge: const Text(
        'Etalem',
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w800,
          color: AppColors.primary,
        ),
      ),
      title: "Let's find your Etalem.",
      subtitle: "Tell us a little about you, and we'll take it from there.",
      onBack: null,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const FieldLabel('Full name'),
          AppTextField(
            hint: 'e.g. Hana Tesfaye',
            controller: _nameCtrl,
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 16),
          const FieldLabel('Phone number'),
          AppTextField(
            hint: '9XX XXX XXX',
            prefixText: '+251  ',
            controller: _phoneCtrl,
            keyboardType: TextInputType.phone,
            onChanged: (_) => setState(() {}),
          ),
        ],
      ),
      primaryLabel: 'Get Started',
      onPrimaryPressed: _valid
          ? () {
              widget.answers.update(() {
                widget.answers.fullName = _nameCtrl.text.trim();
                widget.answers.phone = _phoneCtrl.text.trim();
              });
              widget.onContinue();
            }
          : null,
    );
  }
}
