import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_notice/core/debug/debug_switch.dart';
import 'package:school_notice/core/localization/l10n_extension.dart';
import 'package:school_notice/core/theme/theme_context.dart';
import 'package:school_notice/core/theme/theme_mode_controller.dart';

Future<void> showSettingsSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (_) => const SettingsSheet(),
  );
}

/// Language, theme and the debug switch that makes the next load or save
/// fail once (to demo the Error state and the rollback).
class SettingsSheet extends ConsumerWidget {
  const SettingsSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final sp = context.spacing;
    final languageCode = context.locale.languageCode;
    final themeMode = ref.watch(themeModeControllerProvider);
    final failures = ref.watch(debugSwitchProvider);
    final debug = ref.read(debugSwitchProvider.notifier);

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(sp.md, 0, sp.md, sp.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.t('settings.title'),
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: sp.md),
            _SectionLabel(context.t('settings.language')),
            SizedBox(
              width: double.infinity,
              child: SegmentedButton<String>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(
                    value: 'en',
                    label: Text(context.t('language.en')),
                  ),
                  ButtonSegment(
                    value: 'bn',
                    label: Text(context.t('language.bn')),
                  ),
                ],
                selected: {languageCode},
                onSelectionChanged: (selection) {
                  context.setLocale(Locale(selection.first));
                },
              ),
            ),
            SizedBox(height: sp.md),
            _SectionLabel(context.t('settings.theme')),
            SizedBox(
              width: double.infinity,
              child: SegmentedButton<ThemeMode>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(
                    value: ThemeMode.system,
                    label: Text(context.t('settings.theme_system')),
                  ),
                  ButtonSegment(
                    value: ThemeMode.light,
                    label: Text(context.t('settings.theme_light')),
                  ),
                  ButtonSegment(
                    value: ThemeMode.dark,
                    label: Text(context.t('settings.theme_dark')),
                  ),
                ],
                selected: {themeMode},
                onSelectionChanged: (selection) {
                  ref
                      .read(themeModeControllerProvider.notifier)
                      .select(selection.first);
                },
              ),
            ),
            SizedBox(height: sp.md),
            _SectionLabel(context.t('settings.debug')),
            Text(
              context.t('settings.debug_hint'),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(context.t('settings.fail_load')),
              value: failures.failNextLoad,
              onChanged: debug.setFailNextLoad,
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(context.t('settings.fail_save')),
              value: failures.failNextSave,
              onChanged: debug.setFailNextSave,
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final sp = context.spacing;
    return Padding(
      padding: EdgeInsets.only(bottom: sp.xs),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}
