/// Unlock animation parameters and path customization.
library;

import 'package:denial_sdk/composition.dart';
import 'package:flutter/widgets.dart';

/// Customizes the unlock animation path and timing.
///
/// The host draws the animation; this contribution supplies parameters.
/// Only one animation customization may be active.
@ExtensionPoint(cardinality: ContributionCardinality.zeroOrOne)
abstract interface class ShellUnlockAnimation {
  /// Unique, package-qualified identity.
  String get id;

  /// Animation duration in milliseconds. Null uses the stock duration.
  int? get durationMs;

  /// Stagger delay between items in milliseconds. Null uses the stock stagger.
  int? get staggerMs;

  /// Path type: 'arc', 'spiral', 'wave', 'glitch', 'bounce'. Null uses stock.
  String? get pathType;

  /// Arc/spiral intensity. Null uses stock.
  double? get arcIntensity;

  /// Spin rotation in degrees. Null uses stock.
  double? get spinDegrees;

  /// Final scale factor. Null uses stock.
  double? get finalScale;
}