import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';

import '../widgets/footer.dart';

class SromikSathiScreen extends StatelessWidget {
  final ValueChanged<String> onNavigate;

  const SromikSathiScreen({super.key, required this.onNavigate});

  static const String _releaseUrl =
      'https://github.com/mdjahangir424/SROMIK-SATHI/releases/tag/v1.1.0';
  static const String _downloadUrl =
      'https://github.com/mdjahangir424/SROMIK-SATHI/releases/download/v1.1.0/app-release.apk';
  static const String _repositoryUrl =
      'https://github.com/mdjahangir424/SROMIK-SATHI';
  static const String _checksum =
      '608e7a8b448770855a82e566b862eee48f09ac517e77756bcb9493a2006717ea';

  Future<void> _openUrl(String value) async {
    final uri = Uri.parse(value);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 54, 24, 64),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1080),
                child: Column(
                  children: [
                    Container(
                      width: 104,
                      height: 104,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: colors.primary.withValues(alpha: 0.10),
                        borderRadius: BorderRadius.circular(26),
                      ),
                      child: SvgPicture.asset(
                        'assets/images/sromik_sathi.svg',
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'শ্রমিক সাথী',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'SROMIK SATHI',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 18),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 720),
                      child: Text(
                        'A worker support application designed to make everyday records, useful information and essential tools more accessible to workers in Bangladesh.',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          height: 1.8,
                          color: colors.onSurface.withValues(alpha: 0.76),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        FilledButton.icon(
                          onPressed: () => _openUrl(_downloadUrl),
                          icon: const Icon(Icons.download_rounded),
                          label: const Text('Download APK'),
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 16,
                            ),
                          ),
                        ),
                        OutlinedButton.icon(
                          onPressed: () => _openUrl(_releaseUrl),
                          icon: const Icon(Icons.new_releases_outlined),
                          label: const Text('Release Notes'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 22,
                              vertical: 16,
                            ),
                          ),
                        ),
                        OutlinedButton.icon(
                          onPressed: () => _openUrl(_repositoryUrl),
                          icon: const Icon(Icons.code_rounded),
                          label: const Text('GitHub'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 22,
                              vertical: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 52),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'App Overview',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final columns = constraints.maxWidth >= 700 ? 3 : 1;
                        final items = const [
                          _FeatureItem(
                            icon: Icons.dashboard_outlined,
                            title: 'Easy Dashboard',
                            description:
                                'A central place to view key account information and summaries.',
                          ),
                          _FeatureItem(
                            icon: Icons.receipt_long_outlined,
                            title: 'Records & Reports',
                            description:
                                'Organize records and review information through report screens.',
                          ),
                          _FeatureItem(
                            icon: Icons.calendar_month_outlined,
                            title: 'Calendar & History',
                            description:
                                'Access date-based information and review activity history.',
                          ),
                          _FeatureItem(
                            icon: Icons.account_circle_outlined,
                            title: 'Profile & Settings',
                            description:
                                'Manage profile preferences and application settings.',
                          ),
                          _FeatureItem(
                            icon: Icons.cloud_sync_outlined,
                            title: 'Account Sync',
                            description:
                                'Google-account users can sync supported notification history across devices.',
                          ),
                          _FeatureItem(
                            icon: Icons.phone_android_outlined,
                            title: 'Android App',
                            description:
                                'Download the Android APK from the official GitHub release.',
                          ),
                        ];

                        return GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: items.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: columns,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            mainAxisExtent: 172,
                          ),
                          itemBuilder: (context, index) => items[index],
                        );
                      },
                    ),
                    const SizedBox(height: 42),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: isDark
                            ? colors.surfaceContainerHighest
                            : colors.primary.withValues(alpha: 0.055),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: colors.primary.withValues(alpha: 0.16),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Latest Release',
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),
                          const _ReleaseRow(label: 'Version', value: '1.1.0'),
                          const _ReleaseRow(
                            label: 'Release date',
                            value: '2 December 2026',
                          ),
                          const _ReleaseRow(
                            label: 'Platform',
                            value: 'Android',
                          ),
                          const _ReleaseRow(
                            label: 'Package',
                            value: 'APK · 4.57 MB',
                          ),
                          const SizedBox(height: 14),
                          Text(
                            'SHA-256 checksum',
                            style: theme.textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          SelectableText(
                            _checksum,
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontFamily: 'monospace',
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 18),
                          TextButton.icon(
                            onPressed: () => _openUrl(_releaseUrl),
                            icon: const Icon(Icons.open_in_new_rounded),
                            label: const Text('View official GitHub release'),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),
                    Text(
                      'Developed by Md Jahangir Alam',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'An independent Android application project.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurface.withValues(alpha: 0.65),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          PortfolioFooter(onNavigate: onNavigate),
        ],
      ),
    );
  }
}

class _FeatureItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _FeatureItem({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: colors.primary, size: 28),
          const SizedBox(height: 12),
          Text(title, style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          )),
          const SizedBox(height: 6),
          Text(description, style: theme.textTheme.bodySmall?.copyWith(
            height: 1.5,
            color: colors.onSurface.withValues(alpha: 0.72),
          )),
        ],
      ),
    );
  }
}

class _ReleaseRow extends StatelessWidget {
  final String label;
  final String value;

  const _ReleaseRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodyMedium;
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: style?.copyWith(
              color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.68),
            )),
          ),
          Text(value, style: style?.copyWith(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
