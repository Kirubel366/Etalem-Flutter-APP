import 'package:flutter/foundation.dart';

enum ServiceType { cooking, cleaning, cookingCleaning, babysitting }

extension ServiceTypeX on ServiceType {
  String get label {
    switch (this) {
      case ServiceType.cooking:
        return 'Cooking';
      case ServiceType.cleaning:
        return 'Cleaning';
      case ServiceType.cookingCleaning:
        return 'Cooking & Cleaning';
      case ServiceType.babysitting:
        return 'Babysitting';
    }
  }
}

enum HomeType { apartment, villa, gPlus1, gPlus2, gPlus3 }

extension HomeTypeX on HomeType {
  String get label {
    switch (this) {
      case HomeType.apartment:
        return 'Apartment';
      case HomeType.villa:
        return 'Villa';
      case HomeType.gPlus1:
        return 'G+1';
      case HomeType.gPlus2:
        return 'G+2';
      case HomeType.gPlus3:
        return 'G+3';
    }
  }
}

enum ChildAgeGroup { months0to12, years1to3, years3to10 }

extension ChildAgeGroupX on ChildAgeGroup {
  String get label {
    switch (this) {
      case ChildAgeGroup.months0to12:
        return '0 – 12 months';
      case ChildAgeGroup.years1to3:
        return '1 – 3 years';
      case ChildAgeGroup.years3to10:
        return '3 – 10 years';
    }
  }
}

enum SessionType { fullDay, morning, afternoon }

extension SessionTypeX on SessionType {
  String get label {
    switch (this) {
      case SessionType.fullDay:
        return 'Full Day';
      case SessionType.morning:
        return 'Morning';
      case SessionType.afternoon:
        return 'Afternoon';
    }
  }

  String get timeRange {
    switch (this) {
      case SessionType.fullDay:
        return '8:00 AM – 5:00 PM';
      case SessionType.morning:
        return '8:00 AM – 12:00 PM';
      case SessionType.afternoon:
        return '1:00 PM – 5:00 PM';
    }
  }
}

enum ReachChannel { whatsapp, sms, call }

extension ReachChannelX on ReachChannel {
  String get label {
    switch (this) {
      case ReachChannel.whatsapp:
        return 'WhatsApp';
      case ReachChannel.sms:
        return 'SMS';
      case ReachChannel.call:
        return 'Call';
    }
  }
}

/// Single source of truth for every answer collected across the 11 steps.
/// Passed down the widget tree and mutated via ChangeNotifier so every step
/// can read prior answers and the Continue buttons can react to validity.
class EtalemAnswers extends ChangeNotifier {
  // Step 1 — Welcome
  String fullName = '';
  String phone = '';

  // Step 2 — OTP
  String otp = '';

  // Step 3 — Service selection
  ServiceType? service;

  // Step 5a — Cooking
  int cookingHouseholdSize = 1;
  final Set<String> cuisines = {};
  String otherCuisine = '';

  // Step 5b — Cleaning
  int cleaningRooms = 1;
  HomeType? homeType;
  String? apartmentSize;
  final Set<String> cleaningExtras = {};

  // Step 5c — Babysitting
  int childCount = 1;
  ChildAgeGroup? childAgeGroup;

  // Step 6 — Frequency
  String? frequency;

  // Step 7 — Session type
  SessionType? sessionType;

  // Step 8 — Location
  String area = '';
  String landmark = '';

  // Step 9 — Marketing channel
  String? marketingChannel;

  // Step 10 — Reach preference
  ReachChannel? reachPreference;

  // Step 11 — Notes
  String notes = '';

  // Generated on submit
  String? referenceNumber;

  void update(VoidCallback mutation) {
    mutation();
    notifyListeners();
  }

  /// The ordered list of "5x" branch screens to show, based on the service
  /// picked in step 3. Cooking & Cleaning shows both sub-forms in sequence,
  /// each still labelled "Step 5 of 11" per the wireframe.
  List<String> get branchScreens {
    switch (service) {
      case ServiceType.cooking:
        return ['cooking'];
      case ServiceType.cleaning:
        return ['cleaning'];
      case ServiceType.cookingCleaning:
        return ['cooking', 'cleaning'];
      case ServiceType.babysitting:
        return ['babysitting'];
      case null:
        return [];
    }
  }
}
