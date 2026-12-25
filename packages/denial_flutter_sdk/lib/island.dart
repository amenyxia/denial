/// Dynamic island content and behavior.
library;

import 'package:denial_sdk/composition.dart';
import 'package:flutter/widgets.dart';

/// Replaces or extends the dynamic island content.
///
/// The host draws the island shell; this widget draws what's inside.
/// Multiple contributions stack; the first non-null wins.
@ExtensionPoint(cardinality: ContributionCardinality.zeroOrMore)
abstract interface class ShellIslandContent {
  /// Unique, package-qualified identity.
  String get id;

  /// Priority: higher wins when multiple contribute.
  int get priority;

  /// The island content widget. Null leaves the stock content in place.
  Widget? build(BuildContext context);

  /// Whether this contribution wants the island expanded on notification.
  bool get expandOnNotification;
}