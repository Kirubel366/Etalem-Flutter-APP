import 'package:flutter/material.dart';
import '../../models/answers.dart';
import '../../theme/app_theme.dart';
import '../../widgets/form_inputs.dart';
import '../../widgets/step_scaffold.dart';

class Step5bCleaning extends StatefulWidget {
  const Step5bCleaning({
    super.key,
    required this.answers,
    required this.onContinue,
    required this.onBack,
  });

  final EtalemAnswers answers;
  final VoidCallback onContinue;
  final VoidCallback onBack;

  @override
  State<Step5bCleaning> createState() => _Step5bCleaningState();
}

class _Step5bCleaningState extends State<Step5bCleaning> {
  static const _apartmentSizes = [
    'Studio',
    '1 Bedroom',
    '2 Bedroom',
    '3 Bedroom',
    '4+ Bedroom',
  ];

  @override
  Widget build(BuildContext context) {
    final a = widget.answers;
    final showApartmentSize = a.homeType == HomeType.apartment;
    return StepScaffold(
      stepNumber: 5,
      totalSteps: 11,
      onBack: widget.onBack,
      title: 'Tell us about your\ncleaning needs.',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const FieldLabel('How many rooms need cleaning?'),
          CounterStepper(
            value: a.cleaningRooms,
            onChanged: (v) => a.update(() => a.cleaningRooms = v),
          ),
          const SizedBox(height: 20),
          const FieldLabel('What type of home do you live in?'),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: HomeType.values.map((h) {
              final selected = a.homeType == h;
              return SelectChip(
                label: h.label,
                selected: selected,
                onTap: () => a.update(() {
                  a.homeType = h;
                  if (h != HomeType.apartment) a.apartmentSize = null;
                }),
              );
            }).toList(),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            child: showApartmentSize
                ? Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: AppColors.primary.withOpacity(0.4)),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const FieldLabel('What size is your apartment?'),
                          DropdownButtonFormField<String>(
                            value: a.apartmentSize,
                            isExpanded: true,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white,
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 10),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide:
                                    const BorderSide(color: AppColors.border),
                              ),
                            ),
                            hint: const Text('1 Bedroom'),
                            items: _apartmentSizes
                                .map((s) => DropdownMenuItem(
                                    value: s, child: Text(s)))
                                .toList(),
                            onChanged: (v) =>
                                a.update(() => a.apartmentSize = v),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Only shown when "Apartment" is selected above.',
                            style: TextStyle(
                                fontSize: 11.5, color: AppColors.textMuted),
                          ),
                        ],
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
          const SizedBox(height: 20),
          const FieldLabel('Would you like any extra services?'),
          ...['Laundry & folding clothes', 'Ironing', 'Dishes'].map((e) {
            final checked = a.cleaningExtras.contains(e);
            return CheckTile(
              label: e,
              checked: checked,
              onTap: () => a.update(() {
                if (checked) {
                  a.cleaningExtras.remove(e);
                } else {
                  a.cleaningExtras.add(e);
                }
              }),
            );
          }),
        ],
      ),
      primaryLabel: 'Continue',
      onPrimaryPressed: a.homeType != null &&
              (a.homeType != HomeType.apartment || a.apartmentSize != null)
          ? widget.onContinue
          : null,
    );
  }
}
