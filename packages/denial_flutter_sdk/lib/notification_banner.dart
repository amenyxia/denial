/// Notification banner style and animation.
library;

import 'package:denial_sdk/composition.dart';
import 'package:flutter/widgets.dart';

/// Replaces or extends the notification banner appearance.
///
/// The host draws the banner area; this contribution supplies the widget.
/// Only one banner style may be active.
@ExtensionPoint(cardinality: ContributionCardinality.zeroOrOne)
abstract interface class ShellNotificationBanner {
  /// Unique, package-qualified identity.
  String get id;

  /// The banner widget. Null leaves the stock banner in place.
  Widget? build(BuildContext context, NotificationData data);

  /// Whether this banner wants the shade animation suppressed.
  bool get suppressShadeAnimation;
}