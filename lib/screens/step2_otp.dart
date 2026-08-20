import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/answers.dart';
import '../theme/app_theme.dart';
import '../widgets/step_scaffold.dart';

class Step2Otp extends StatefulWidget {
  const Step2Otp({
    super.key,
    required this.answers,
    required this.onContinue,
    required this.onBack,
  });

  final EtalemAnswers answers;
  final VoidCallback onContinue;
  final VoidCallback onBack;

  @override
  State<Step2Otp> createState() => _Step2OtpState();
}

class _Step2OtpState extends State<Step2Otp> {
  final List<TextEditingController> _controllers =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _nodes = List.generate(6, (_) => FocusNode());

  Timer? _timer;
  int _secondsLeft = 30;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    _secondsLeft = 30;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_secondsLeft == 0) {
        t.cancel();
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }

  String get _code => _controllers.map((c) => c.text).join();

  void _onDigitChanged(int index, String value) {
    if (value.isNotEmpty && index < 5) {
      _nodes[index + 1].requestFocus();
    }
    setState(() {});
    if (_code.length == 6) {
      // Auto-submit on the 6th digit.
      widget.answers.update(() => widget.answers.otp = _code);
      widget.onContinue();
    }
  }

  String get _maskedPhone {
    final p = widget.answers.phone;
    if (p.length < 3) return '+251 9** *** ***';
    return '+251 ${p.substring(0, 1)}** *** ${p.length >= 6 ? p.substring(p.length - 3) : "***"}';
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final c in _controllers) {
      c.dispose();
    }
    for (final n in _nodes) {
      n.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StepScaffold(
      stepNumber: 2,
      totalSteps: 11,
      onBack: widget.onBack,
      title: "Verify it's you.",
      subtitle: 'We sent a 6-digit code to $_maskedPhone.',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(6, (i) => _digitBox(i)),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Text(
                "Didn't get a code? ",
                style: TextStyle(fontSize: 13, color: AppColors.textMuted),
              ),
              GestureDetector(
                onTap: _secondsLeft == 0 ? _startCountdown : null,
                child: Text(
                  _secondsLeft == 0
                      ? 'Resend'
                      : 'Resend in 00:${_secondsLeft.toString().padLeft(2, '0')}',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: _secondsLeft == 0
                        ? AppColors.primary
                        : AppColors.textMuted,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      primaryLabel: 'Verify & Continue',
      onPrimaryPressed: _code.length == 6
          ? () {
              widget.answers.update(() => widget.answers.otp = _code);
              widget.onContinue();
            }
          : null,
    );
  }

  Widget _digitBox(int i) {
    final filled = _controllers[i].text.isNotEmpty;
    return SizedBox(
      width: 44,
      height: 52,
      child: TextField(
        controller: _controllers[i],
        focusNode: _nodes[i],
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
          counterText: '',
          contentPadding: EdgeInsets.zero,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: filled ? AppColors.primary : AppColors.border,
              width: filled ? 1.6 : 1,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: filled ? AppColors.primary : AppColors.border,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.primary, width: 1.6),
          ),
        ),
        onChanged: (v) => _onDigitChanged(i, v),
      ),
    );
  }
}
