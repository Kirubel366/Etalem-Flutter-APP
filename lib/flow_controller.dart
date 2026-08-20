import 'dart:math';
import 'package:flutter/material.dart';
import 'models/answers.dart';
import 'theme/app_theme.dart';
import 'screens/step1_welcome.dart';
import 'screens/step2_otp.dart';
import 'screens/step3_service.dart';
import 'screens/step4_transition.dart';
import 'screens/step5_branch/step5a_cooking.dart';
import 'screens/step5_branch/step5b_cleaning.dart';
import 'screens/step5_branch/step5c_babysitting.dart';
import 'screens/step6_frequency.dart';
import 'screens/step7_session.dart';
import 'screens/step8_location.dart';
import 'screens/step9_marketing.dart';
import 'screens/step10_reach.dart';
import 'screens/step11_notes.dart';
import 'screens/confirmation.dart';

/// Fixed step keys that always appear, in order, with the dynamic step-5
/// branch keys spliced in between 'transition' and 'frequency'.
class EtalemFlow extends StatefulWidget {
  const EtalemFlow({super.key});

  @override
  State<EtalemFlow> createState() => _EtalemFlowState();
}

class _EtalemFlowState extends State<EtalemFlow> {
  final EtalemAnswers _answers = EtalemAnswers();

  // History of screen keys actually visited, so Back always works even
  // though the step-5 branch is dynamic.
  final List<String> _history = ['welcome'];
  bool _submitted = false;

  String get _current => _history.last;

  void _goTo(String key) {
    setState(() => _history.add(key));
  }

  void _back() {
    if (_history.length > 1) {
      setState(() => _history.removeLast());
    }
  }

  void _next() {
    switch (_current) {
      case 'welcome':
        _goTo('otp');
        break;
      case 'otp':
        _goTo('service');
        break;
      case 'service':
        _goTo('transition');
        break;
      case 'transition':
        _goTo(_answers.branchScreens.first);
        break;
      case 'cooking':
        // Cooking & Cleaning combo continues into cleaning; plain cooking
        // moves on to frequency.
        if (_answers.branchScreens.length > 1 &&
            _answers.branchScreens[1] == 'cleaning') {
          _goTo('cleaning');
        } else {
          _goTo('frequency');
        }
        break;
      case 'cleaning':
        _goTo('frequency');
        break;
      case 'babysitting':
        _goTo('frequency');
        break;
      case 'frequency':
        _goTo('session');
        break;
      case 'session':
        _goTo('location');
        break;
      case 'location':
        _goTo('marketing');
        break;
      case 'marketing':
        _goTo('reach');
        break;
      case 'reach':
        _goTo('notes');
        break;
      case 'notes':
        _submit();
        break;
    }
  }

  void _submit() {
    final rand = Random();
    final ref = 'ET-${DateTime.now().year}-${1000 + rand.nextInt(9000)}';
    _answers.update(() => _answers.referenceNumber = ref);
    setState(() => _submitted = true);
  }

  Widget _buildStep() {
    switch (_current) {
      case 'welcome':
        return Step1Welcome(answers: _answers, onContinue: _next);
      case 'otp':
        return Step2Otp(answers: _answers, onContinue: _next, onBack: _back);
      case 'service':
        return Step3Service(
            answers: _answers, onContinue: _next, onBack: _back);
      case 'transition':
        return Step4Transition(
            answers: _answers, onContinue: _next, onBack: _back);
      case 'cooking':
        return Step5aCooking(
            answers: _answers, onContinue: _next, onBack: _back);
      case 'cleaning':
        return Step5bCleaning(
            answers: _answers, onContinue: _next, onBack: _back);
      case 'babysitting':
        return Step5cBabysitting(
            answers: _answers, onContinue: _next, onBack: _back);
      case 'frequency':
        return Step6Frequency(
            answers: _answers, onContinue: _next, onBack: _back);
      case 'session':
        return Step7Session(
            answers: _answers, onContinue: _next, onBack: _back);
      case 'location':
        return Step8Location(
            answers: _answers, onContinue: _next, onBack: _back);
      case 'marketing':
        return Step9Marketing(
            answers: _answers, onContinue: _next, onBack: _back);
      case 'reach':
        return Step10Reach(
            answers: _answers, onContinue: _next, onBack: _back);
      case 'notes':
        return Step11Notes(
            answers: _answers, onSubmit: _submit, onBack: _back);
      default:
        return const SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      // ListenableBuilder rebuilds the current step whenever any answer
      // changes (answers.update() -> notifyListeners()), which is what
      // keeps selection states (radio dots, chips, checkboxes) in sync —
      // several step screens are plain StatelessWidgets and rely on this
      // rather than their own setState.
      body: ListenableBuilder(
        listenable: _answers,
        builder: (context, _) {
          return AnimatedSwitcher(
            duration: const Duration(milliseconds: 260),
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0.04, 0),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            ),
            child: _submitted
                ? ConfirmationScreen(
                    key: const ValueKey('confirmation'), answers: _answers)
                : KeyedSubtree(
                    key: ValueKey(_current),
                    child: _buildStep(),
                  ),
          );
        },
      ),
    );
  }
}
