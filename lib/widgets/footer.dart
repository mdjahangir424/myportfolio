
import 'package:flutter/material.dart';
import '../data/social_data.dart';
import '../utils/external_link.dart';
import '../utils/app_colors.dart';

class PortfolioFooter extends StatelessWidget {
  final ValueChanged<String> onNavigate;

  const PortfolioFooter({
    super.key,
    required this.onNavigate,
  });


  Future<void> _openUrl(String url) async {
    await launchExternalUrl(url);
  }

  Widget _footerHeading(
    String title,
    Color textColor,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Text(
        title,
        style: TextStyle(
          color: textColor,
          fontSize: 17,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _footerLink(
    String title,
    Color textColor, {
    VoidCallback? onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        child: Text(
          title,
          style: TextStyle(
            color: textColor,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _footerColumn({
    required String title,
    required List<Widget> children,
    required Color headingColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _footerHeading(title, headingColor),
        ...children,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colors = theme.colorScheme;

    final backgroundColor = isDark ? AppColors.darkBackground : AppColors.tint;
    final headingColor = colors.onSurface;
    final textColor = colors.onSurfaceVariant;
    final dividerColor = colors.outlineVariant;

    final quickLinks = [
      'Home',
      'About',
      'Skills',
      'Courses',
      'Services',
      'Projects',
      'Automation',
      'Contact',
    ];

    final expertise = [
      'Flutter Development',
      'Dart Programming',
      'Firebase',
      'AI Agent Development',
    ];

    final services = [
      'App Development',
      'AI Automation',
      'Workflow Automation',
    ];

    final socialLinks = socialData.where(
      (item) =>
          item.name != 'Email' && item.name != 'WhatsApp',
    );

    return Container(
      width: double.infinity,
      color: backgroundColor,
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 55,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.maxWidth;

                  // ৪ কলাম ৭২০px থেকে (মোবাইলের Desktop mode ~৯৮০px ধরে),
                  // ২ কলাম ৪৮০px থেকে, এর নিচে ১ কলাম।
                  final itemWidth = width >= 720
                      ? (width - 72) / 4
                      : width >= 480
                          ? (width - 24) / 2
                          : width;

                  return Wrap(
                    spacing: 24,
                    runSpacing: 35,
                    children: [
                      SizedBox(
                        width: itemWidth,
                        child: _footerColumn(
                          title: 'Quick Links',
                          headingColor: headingColor,
                          children: quickLinks.map((item) {
                            return _footerLink(
                              item,
                              textColor,
                              onTap: () => onNavigate(item),
                            );
                          }).toList(),
                        ),
                      ),

                      SizedBox(
                        width: itemWidth,
                        child: _footerColumn(
                          title: 'My Expertise',
                          headingColor: headingColor,
                          children: expertise.map((item) {
                            return _footerLink(
                              item,
                              textColor,
                              onTap: () => onNavigate('Skills'),
                            );
                          }).toList(),
                        ),
                      ),

                      SizedBox(
                        width: itemWidth,
                        child: _footerColumn(
                          title: 'Services',
                          headingColor: headingColor,
                          children: services.map((item) {
                            return _footerLink(
                              item,
                              textColor,
                              onTap: () => onNavigate('Services'),
                            );
                          }).toList(),
                        ),
                      ),

                      SizedBox(
                        width: itemWidth,
                        child: _footerColumn(
                          title: 'Connect With Me',
                          headingColor: headingColor,
                          children: socialLinks.map((item) {
                            return Padding(
                              padding: const EdgeInsets.only(
                                bottom: 12,
                              ),
                              child: InkWell(
                                onTap: () => _openUrl(item.url),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      item.icon,
                                      size: 18,
                                      color: colors.primary,
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      item.name,
                                      style: TextStyle(
                                        color: textColor,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 40),

              Divider(
                color: dividerColor,
                thickness: 1,
              ),

              const SizedBox(height: 25),

              Wrap(
                spacing: 20,
                runSpacing: 20,
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Let's Work Together",
                        style: TextStyle(
                          color: headingColor,
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 7),
                      Text(
                        'Have a project in mind? Get in touch with me.',
                        style: TextStyle(
                          color: textColor,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),

                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      OutlinedButton.icon(
                        onPressed: () => _openUrl(
                          'mailto:mdjahangir424@outlook.com',
                        ),
                        icon: const Icon(Icons.email_outlined),
                        label: const Text('Email Me'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: isDark
                              ? Colors.white
                              : colors.onSurface,
                          side: BorderSide(
                            color: colors.primary,
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 14,
                          ),
                        ),
                      ),

                      ElevatedButton.icon(
                        onPressed: () => _openUrl(
                          'https://wa.me/8801778600028',
                        ),
                        icon: const Icon(Icons.chat_outlined),
                        label: const Text('WhatsApp'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: colors.primary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 30),

              Divider(
                color: dividerColor,
                thickness: 1,
              ),

              const SizedBox(height: 22),

              Text(
                'Legal Information',
                style: TextStyle(
                  color: headingColor,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 14),

              Wrap(
                spacing: 22,
                runSpacing: 12,
                children: [
                  _footerLink(
                    'Privacy Policy',
                    textColor,
                    onTap: () => onNavigate('Privacy Policy'),
                  ),
                  _footerLink(
                    'Terms & Conditions',
                    textColor,
                    onTap: () => onNavigate('Terms & Conditions'),
                  ),
                  _footerLink(
                    'Disclaimer',
                    textColor,
                    onTap: () => onNavigate('Disclaimer'),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              Divider(
                color: dividerColor,
                thickness: 1,
              ),

              const SizedBox(height: 18),

              Center(
                child: Text(
                  '© 2026 Md Jahangir Alam. All Rights Reserved.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
