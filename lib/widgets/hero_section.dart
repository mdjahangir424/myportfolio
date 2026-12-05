
import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback onViewProjects;
  final VoidCallback onContact;

  const HeroSection({
    super.key,
    required this.onViewProjects,
    required this.onContact,
  });

  static const String profileImage =
      'assets/images/jahangir_profile.webp';

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 750;

        final introduction = _buildIntroduction(
          context,
          isMobile,
        );

        final profile = _buildProfileVisual(context);

        return Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 24 : 70,
            vertical: isMobile ? 55 : 90,
          ),
          decoration: const BoxDecoration(
            color: AppColors.primary,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 1150,
              ),
              child: isMobile
                  ? Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        introduction,
                        const SizedBox(height: 45),
                        Center(child: profile),
                      ],
                    )
                  : Row(
                      crossAxisAlignment:
                          CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 6,
                          child: introduction,
                        ),
                        const SizedBox(width: 55),
                        Expanded(
                          flex: 4,
                          child: Center(child: profile),
                        ),
                      ],
                    ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildIntroduction(
    BuildContext context,
    bool isMobile,
  ) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 9,
          ),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.16),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.35),
            ),
          ),
          child: const Text(
            'AVAILABLE FOR OPPORTUNITIES',
            style: TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
            ),
          ),
        ),

        const SizedBox(height: 26),

        Text(
          'Hello, I am',
          style: theme.textTheme.titleLarge?.copyWith(
            color: Colors.white.withValues(alpha: 0.90),
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          'Md Jahangir Alam',
          style: theme.textTheme.headlineMedium?.copyWith(
            color: Colors.white,
            fontSize: isMobile ? 34 : 46,
            fontWeight: FontWeight.w900,
            height: 1.15,
          ),
        ),

        const SizedBox(height: 18),

        Text(
          'Flutter Developer &\nAI Automation Specialist',
          style: theme.textTheme.titleLarge?.copyWith(
            color: Colors.white,
            fontSize: isMobile ? 20 : 25,
            fontWeight: FontWeight.w800,
            height: 1.45,
          ),
        ),

        const SizedBox(height: 22),

        Text(
          'I build modern cross-platform applications and '
          'intelligent automation solutions. I focus on '
          'creating reliable digital experiences that help '
          'businesses and individuals work smarter.',
          style: theme.textTheme.bodyLarge?.copyWith(
            height: 1.85,
            color: Colors.white.withValues(alpha: 0.92),
            fontWeight: FontWeight.w500,
          ),
        ),

        const SizedBox(height: 30),

        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            ElevatedButton.icon(
              onPressed: onViewProjects,
              icon: const Icon(Icons.work_outline),
              label: const Text('View Projects'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppColors.primary,
                textStyle: const TextStyle(
                  fontWeight: FontWeight.w800,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 17,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
            ),

            OutlinedButton.icon(
              onPressed: onContact,
              icon: const Icon(Icons.mail_outline),
              label: const Text('Contact Me'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                textStyle: const TextStyle(
                  fontWeight: FontWeight.w800,
                ),
                side: const BorderSide(
                  color: Colors.white,
                  width: 1.5,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 17,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 28),

        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: const [
            _HeroSkillChip(
              icon: Icons.phone_android,
              label: 'Flutter',
            ),
            _HeroSkillChip(
              icon: Icons.smart_toy_outlined,
              label: 'AI Agents',
            ),
            _HeroSkillChip(
              icon: Icons.account_tree_outlined,
              label: 'Automation',
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProfileVisual(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      constraints: const BoxConstraints(
        maxWidth: 360,
      ),
      width: double.infinity,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.55),
          width: 2,
        ),
        boxShadow: [
          // Soft blue glow around the photo frame.
          BoxShadow(
            color: AppColors.primaryBright.withValues(alpha: 0.70),
            blurRadius: 60,
            spreadRadius: 4,
          ),
          // Deep blue drop shadow for depth.
          BoxShadow(
            color: AppColors.primaryDark.withValues(alpha: 0.65),
            blurRadius: 40,
            offset: const Offset(0, 22),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(21),
        child: AspectRatio(
          aspectRatio: 0.82,
          child: Image.asset(
            profileImage,
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
            filterQuality: FilterQuality.high,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: colors.surfaceContainerHighest,
                alignment: Alignment.center,
                child: Icon(
                  Icons.person_outline,
                  size: 100,
                  color: colors.primary,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _HeroSkillChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _HeroSkillChip({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 9,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.45),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 16,
            color: Colors.white,
          ),
          const SizedBox(width: 7),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
