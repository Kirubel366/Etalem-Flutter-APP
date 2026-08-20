# Etalem — Service Request Flow

A Flutter implementation of the 11-step Etalem onboarding/booking form
(cooking, cleaning, and babysitting home services), built from the provided
wireframes.

## Run it

```bash
flutter pub get
flutter run
```

No external packages beyond Flutter itself — `flutter pub get` should
resolve instantly and offline-safe (only `cupertino_icons`, which ships
with every new Flutter project).

## Structure

```
lib/
  main.dart                     — app entry point
  flow_controller.dart          — owns step order, back-nav history, branching, submit
  models/answers.dart           — single source of truth for every form answer
  theme/app_theme.dart          — brand color palette + text theme
  widgets/step_scaffold.dart    — shared white card / progress bar / continue button chrome
  widgets/form_inputs.dart      — OptionTile, CheckTile, SelectChip, CounterStepper, etc.
  screens/                      — one file per step (step1_welcome.dart ... step11_notes.dart)
  screens/step5_branch/         — the three service-specific step 5 variants
  screens/confirmation.dart     — terminal "You're all set!" screen
```

## How the flow works

`EtalemFlow` keeps a `_history` list of visited step keys, so Back always
works correctly even though step 5 is dynamic. `_next()` decides where to
go based on the service picked in step 3:

- Cooking → step 5 shows the Cooking form only
- Cleaning → step 5 shows the Cleaning form only
- Babysitting → step 5 shows the Babysitting form only
- Cooking & Cleaning → step 5 shows **both** forms back-to-back (Cooking,
  then Cleaning) — each screen still displays "STEP 5 OF 11" per the
  wireframe, since the brief doesn't define a distinct step number for the
  combined case.

All answers live in `EtalemAnswers` (a `ChangeNotifier`); `flow_controller`
wraps the current step in a `ListenableBuilder` so every selection —
radio, checkbox, chip — updates instantly across the app.

## Assumptions made where the wireframe/dev notes were ambiguous

| Area | Decision |
|---|---|
| Cuisine preference (5a) | Multi-select chips; picking "Other" reveals a free-text field |
| Cooking & Cleaning combo (5) | Shows Cooking form, then Cleaning form, both labeled "Step 5 of 11" |
| Stepper min/max (5a/5b/5c) | Min 1, soft cap of 20 |
| Apartment size field (5b) | Animates in/out (`AnimatedSize`) as home type changes |
| Progress bar | Literal `stepNumber / 11` fill, no per-group reset |
| Reach preference "SMS"/"Call" | Included in the UI as specified in the wireframe, even though the dev note flags them as not yet valid backend values — that's a backend/Jira config concern, not a UI one |
| Reference number | Client-generated placeholder (`ET-<year>-<random 4 digits>`) on submit, since there's no backend in scope |
| Confirmation ETA text | Static "within 2 hours" per the wireframe, since the dev note calls it illustrative |

## Not implemented (flagged as open questions in the wireframe itself)

- Per-child age groups when multiple children have different ages
  (dev note on step 5c explicitly calls this unresolved)
- Landmark field map picker (dev note confirms none exists in this wireframe)
- Real backend/API submission — the submit button just shows the
  confirmation screen with a locally generated reference number
