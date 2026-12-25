/// Fingerprint mark style and animation.
library;

import 'package:denial_sdk/composition.dart';
import 'package:flutter/widgets.dart';

/// Replaces or extends the fingerprint mark appearance.
///
/// The host draws the mark area; this contribution supplies the widget.
/// Only one mark style may be active.
@ExtensionPoint(cardinality: ContributionCardinality.zeroOrOne)
abstract interface class ShellFingerprintMark {
  /// Unique, package-qualified identity.
  String get id;

  /// The mark widget. Null leaves the stock mark in place.
  Widget? build(BuildContext context);

  /// Whether this mark wants the unlock animation suppressed.
  bool get suppressUnlockAnimation;
}