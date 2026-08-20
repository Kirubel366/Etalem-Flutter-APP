import 'package:flutter/material.dart';
import '../models/answers.dart';
import '../widgets/form_inputs.dart';
import '../widgets/step_scaffold.dart';

class Step11Notes extends StatefulWidget {
  const Step11Notes({
    super.key,
    required this.answers,
    required this.onSubmit,
    required this.onBack,
  });

  final EtalemAnswers answers;
  final VoidCallback onSubmit;
  final VoidCallback onBack;

  @override
  State<Step11Notes> createState() => _Step11NotesState();
}

class _Step11NotesState extends State<Step11Notes> {
  late final TextEditingController _notesCtrl =
      TextEditingController(text: widget.answers.notes);

  @override
  Widget build(BuildContext context) {
    return StepScaffold(
      stepNumber: 11,
      totalSteps: 11,
      onBack: widget.onBack,
      title: "Anything else you'd\nlike us to know?",
      subtitle: "Optional — feel free to skip if there's nothing else to add.",
      body: AppTextField(
        hint: 'Allergies, pets, access instructions, or any special requests...',
        controller: _notesCtrl,
        maxLines: 5,
        onChanged: (v) => widget.answers.notes = v,
      ),
      primaryLabel: 'Find My Etalem',
      onPrimaryPressed: () {
        widget.answers.update(() => widget.answers.notes = _notesCtrl.text);
        widget.onSubmit();
      },
      secondaryLabel: 'Skip and submit',
      onSecondaryPressed: () {
        widget.answers.update(() => widget.answers.notes = '');
        widget.onSubmit();
      },
    );
  }
}
