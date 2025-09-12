import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inspector_app/core/theme/theme_provider.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool notificationsOn = true;

  // sample text size options
  String textSize = 'Medium';

  void _openLanguageSelector() {
    // TODO: Replace with real navigation/localization flow
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: const Text('English'),
                trailing: const Icon(Icons.check),
                onTap: () => Navigator.of(ctx).pop(),
              ),
              ListTile(
                title: const Text('සිංහල'),
                onTap: () => Navigator.of(ctx).pop(),
              ),
              ListTile(
                title: const Text('தமிழ்'),
                onTap: () => Navigator.of(ctx).pop(),
              ),
            ],
          ),
        );
      },
    );
  }

  void _openTextSizePicker() {
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RadioListTile<String>(
                title: const Text('Small'),
                value: 'Small',
                groupValue: textSize,
                onChanged: (v) {
                  setState(() => textSize = v!);
                  Navigator.of(ctx).pop();
                },
              ),
              RadioListTile<String>(
                title: const Text('Medium'),
                value: 'Medium',
                groupValue: textSize,
                onChanged: (v) {
                  setState(() => textSize = v!);
                  Navigator.of(ctx).pop();
                },
              ),
              RadioListTile<String>(
                title: const Text('Large'),
                value: 'Large',
                groupValue: textSize,
                onChanged: (v) {
                  setState(() => textSize = v!);
                  Navigator.of(ctx).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _openAppLockSetup() {
    // placeholder
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('App lock setup (placeholder)')),
    );
  }

  void _openAbout() {
    showAboutDialog(
      context: context,
      applicationName: 'Inspector',
      applicationVersion: '0.1.0',
      applicationLegalese: 'Privacy-first anonymous reporting (demo)',
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final tt = theme.textTheme;
    final iconSize = IconTheme.of(context).size ?? 24.0;
    final isDark = ref.watch(themeModeProvider) == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text('Settings'),
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SettingCard(
            leading: FaIcon(
              FontAwesomeIcons.language,
              size: iconSize,
              color: cs.primary,
            ),
            title: 'Change Language',
            subtitle: 'Sinhala / English / Tamil',
            onTap: _openLanguageSelector,
          ),
          SettingCard(
            leading: FaIcon(
              FontAwesomeIcons.lock,
              size: iconSize,
              color: cs.primary,
            ),
            title: 'App Lock',
            subtitle: 'Secure app with a PIN or biometric',
            onTap: _openAppLockSetup,
          ),

          // Notifications as an adaptive switch inside a Card
          Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: SwitchListTile.adaptive(
              secondary: FaIcon(
                FontAwesomeIcons.bell,
                size: iconSize,
                color: cs.primary,
              ),
              title: Text('Notifications', style: tt.titleMedium),
              subtitle: Text('Enable news & alerts', style: tt.bodySmall),
              value: notificationsOn,
              onChanged: (val) => setState(() => notificationsOn = val),
              activeColor: cs.primary,
            ),
          ),
          Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: SwitchListTile.adaptive(
              secondary: FaIcon(
                isDark ? FontAwesomeIcons.moon : FontAwesomeIcons.solidSun,
                size: iconSize,
                color: cs.primary,
              ),
              title: Text('Dark Mode', style: tt.titleMedium),
              subtitle: Text(
                'Switch between light and dark theme',
                style: tt.bodySmall,
              ),
              value: isDark,
              activeColor: cs.primary,
              onChanged: (_) => ref.read(themeModeProvider.notifier).toggle(),
            ),
          ),
          SettingCard(
            leading: FaIcon(
              FontAwesomeIcons.textHeight,
              size: iconSize,
              color: cs.primary,
            ),
            title: 'Text Size',
            subtitle: textSize,
            onTap: _openTextSizePicker,
            trailing: Icon(
              Icons.chevron_right,
              color: cs.onSurface.withValues(alpha: 0.6),
            ),
          ),

          SettingCard(
            leading: FaIcon(
              FontAwesomeIcons.circleInfo,
              size: iconSize,
              color: cs.primary,
            ),
            title: 'About this app',
            onTap: _openAbout,
          ),

          // Reputation Score: disabled tile, consistent style, use colorScheme
          Opacity(
            opacity: 0.65,
            child: Card(
              color: theme.cardColor,
              margin: const EdgeInsets.only(top: 8),
              child: ListTile(
                leading: FaIcon(
                  FontAwesomeIcons.star,
                  size: iconSize,
                  color: cs.onSurface.withValues(alpha: 0.6),
                ),
                title: Text('Reputation Score', style: tt.titleMedium),
                subtitle: Text('Coming soon', style: tt.bodySmall),
                trailing: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: cs.primary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Coming Soon',
                    style: tt.labelSmall?.copyWith(
                      color: cs.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                enabled: false,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Reusable settings card to keep UI consistent
class SettingCard extends StatelessWidget {
  final Widget leading;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  const SettingCard({
    super.key,
    required this.leading,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tt = theme.textTheme;
    final cs = theme.colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: leading,
        title: Text(
          title,
          style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        subtitle: subtitle != null
            ? Text(subtitle!, style: tt.bodySmall)
            : null,
        trailing:
            trailing ??
            Icon(
              Icons.chevron_right,
              color: cs.onSurface.withValues(alpha: 0.6),
            ),
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    );
  }
}
