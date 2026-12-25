/// Music visualizer style and rendering.
library;

import 'package:denial_sdk/composition.dart';
import 'package:flutter/widgets.dart';

/// Replaces or extends the music visualizer appearance.
///
/// The host draws the visualizer area; this contribution supplies the widget.
/// Only one visualizer style may be active.
@ExtensionPoint(cardinality: ContributionCardinality.zeroOrOne)
abstract interface class ShellMusicVisualizer {
  /// Unique, package-qualified identity.
  String get id;

  /// The visualizer widget. Null leaves the stock visualizer in place.
  Widget? build(BuildContext context, List<double> levels);

  /// Whether this visualizer wants the background blurred.
  bool get blurBackground;
}