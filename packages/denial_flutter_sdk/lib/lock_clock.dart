/// Clock face replacement for the lock screen.
library;

import 'package:denial_sdk/composition.dart';
import 'package:flutter/widgets.dart';

/// Replaces the lock screen clock face with a custom widget.
///
/// Only one clock face may be active. The host draws the date and battery
/// line around it; this widget draws only the time digits.
@ExtensionPoint(cardinality: ContributionCardinality.zeroOrOne)
abstract interface class ShellLockClockFace {
  /// Unique, package-qualified identity.
  String get id;

  /// The time digits widget. Null leaves the stock clock in place.
  Widget? build(BuildContext context, DateTime now);

  /// Whether this face wants the date line hidden.
  bool get hideDate;

  /// Whether this face wants the battery line hidden.
  bool get hideBattery;
}