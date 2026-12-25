@Plugin()
library;

import 'src/desktop/desktop_workspace.dart' show DesktopMetrics;
import 'src/features/default_shell/default_shell_app.dart';
import 'src/widgets/lock/encrypted_home_unlock.dart';

import 'package:denial_flutter_sdk/application.dart';
import 'package:denial_flutter_sdk/surfaces.dart';
import 'package:denial_flutter_sdk/dashboard.dart';
import 'package:denial_flutter_sdk/launcher.dart';
import 'package:denial_flutter_sdk/lock_screen.dart';
import 'package:denial_flutter_sdk/pets.dart';
import 'package:denial_flutter_sdk/shell.dart' show EncryptedHome;
import 'package:denial_flutter_sdk/actions.dart';
import 'package:denial_flutter_sdk/plugin_settings.dart';
import 'package:denial_flutter_sdk/status_bar.dart';
import 'package:denial_flutter_sdk/window_frames.dart';
import 'package:denial_flutter_sdk/window_rules.dart';
import 'package:denial_flutter_sdk/lock_clock.dart';
import 'package:denial_flutter_sdk/island.dart';
import 'package:denial_flutter_sdk/unlock_animation.dart';
import 'package:denial_flutter_sdk/fingerprint_mark.dart';
import 'package:denial_flutter_sdk/music_visualizer.dart';
import 'package:denial_flutter_sdk/notification_banner.dart';
import 'package:denial_sdk/composition.dart';
import 'package:flutter/widgets.dart';

/// Reference scene mounts plugin-declared surfaces through the SDK.
@Provides(ShellApplication)
class ReferenceDesktop implements ShellApplication {
  const ReferenceDesktop({
    this.surfaces = const [],
    this.workAreas = const [],
    this.launcher,
    this.actions = const [],
    this.launcherSources = const [],
    this.dashboardCards = const [],
    this.quickTiles = const [],
    this.statusMarks = const [],
    this.lockWidgets = const [],
    this.settingsPages = const [],
    this.windowRules = const [],
    this.petHolds,
    this.petShadows,
    this.windowFrame,
    this.lockClockFace,
    this.islandContent = const [],
    this.unlockAnimation,
    this.fingerprintMark,
    this.musicVisualizer,
    this.notificationBanner,
  });
  final List<ShellSurface> surfaces;
  final List<ShellWorkArea> workAreas;
  final ShellLauncher? launcher;
  final List<ShellAction> actions;
  final List<ShellLauncherSource> launcherSources;
  final List<ShellDashboardCard> dashboardCards;
  final List<ShellQuickTile> quickTiles;
  final List<ShellStatusMark> statusMarks;
  final List<ShellLockWidget> lockWidgets;
  final List<ShellSettingsPage> settingsPages;
  final List<ShellWindowRules> windowRules;

  /// Which window holds a desktop pet the user drags. Without one, pets are
  /// only ever let go free.
  final ShellPetHolds? petHolds;

  /// What a held pet casts on its window. Without one, nothing.
  final ShellPetShadows? petShadows;

  /// What draws the frame of decorated windows. Without one, the desktop
  /// draws its own border.
  final ShellWindowFrame? windowFrame;

  /// Replaces the lock screen clock face. Without one, the stock clock draws.
  final ShellLockClockFace? lockClockFace;

  /// Extends or replaces the dynamic island content. Empty leaves stock content.
  final List<ShellIslandContent> islandContent;

  /// Customizes the unlock animation path and timing. Without one, stock animation.
  final ShellUnlockAnimation? unlockAnimation;

  /// Replaces the fingerprint mark appearance. Without one, stock mark draws.
  final ShellFingerprintMark? fingerprintMark;

  /// Replaces the music visualizer style. Without one, stock visualizer draws.
  final ShellMusicVisualizer? musicVisualizer;

  /// Replaces the notification banner style. Without one, stock banner draws.
  final ShellNotificationBanner? notificationBanner;

  @override
  Widget createShell() {
    // Every frame rectangle the desktop computes follows these margins, so
    // they are fixed before anything is laid out.
    DesktopMetrics.useWindowFrameMargins(
      windowFrame?.margins,
      maximized: windowFrame?.maximizedMargins,
      reach: windowFrame?.reach,
    );
    // A phone's encrypted home asks for its PIN before this shell starts.
    EncryptedHome.useUnlockView(
      (unlocked) => EncryptedHomeUnlock(unlocked: unlocked),
    );
    return DenialShellApp(
      desktopSurfaces: surfaces,
      desktopWorkAreas: workAreas,
      desktopLauncher: launcher,
      actions: actions,
      launcherSources: launcherSources,
      dashboardCards: dashboardCards,
      quickTiles: quickTiles,
      statusMarks: statusMarks,
      lockWidgets: lockWidgets,
      settingsPages: settingsPages,
      windowRules: windowRules,
      desktopPetHolds: petHolds,
      desktopPetShadows: petShadows,
      desktopWindowFrame: windowFrame,
      lockClockFace: lockClockFace,
      islandContent: islandContent,
      unlockAnimation: unlockAnimation,
      fingerprintMark: fingerprintMark,
      musicVisualizer: musicVisualizer,
      notificationBanner: notificationBanner,
    );
  }
}
