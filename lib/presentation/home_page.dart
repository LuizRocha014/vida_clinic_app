import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vida_clinic_app/presentation/controllers/home_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final controller = Get.put(HomeController(), permanent: true);
    final subtleFg = scheme.onSurface.withValues(alpha: 0.45);

    return Scaffold(
      appBar: AppBar(
        title: const Text('VidaClinic'),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Início',
              style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.02,
                  ),
            ),
            const SizedBox(height: 10),
            Text(
              'Escolha o módulo abaixo para cadastrar pacientes e gerenciar o prontuário.',
              style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant.withValues(alpha: 0.9),
                    height: 1.5,
                  ),
            ),
            const SizedBox(height: 28),
            Expanded(
              child: Obx(() {
                final items = controller.menuitems.toList();
                return ListView.separated(
                  itemCount: items.length,
                  separatorBuilder: (context, _) => const SizedBox(height: 14),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return _SoftMenuTile(
                      icon: item.icon,
                      title: item.title,
                      subtitle: item.subTitle,
                      chevronColor: subtleFg,
                      onTap: () => controller.navigateTo(item.route),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

/// Card-free tile: softly filled surface and rounded ripple, no hard outline.
class _SoftMenuTile extends StatelessWidget {
  const _SoftMenuTile({
    required this.icon,
    required this.title,
    this.subtitle,
    required this.chevronColor,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Color chevronColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final iconBg = scheme.primary.withValues(alpha: 0.10);
    final iconFg = scheme.primary.withValues(alpha: 0.78);

    return Material(
      color: scheme.surfaceContainerLow,
      borderRadius: BorderRadius.circular(22),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        splashColor: scheme.primary.withValues(alpha: 0.06),
        highlightColor: scheme.primary.withValues(alpha: 0.04),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 16, 14, 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, size: 24, color: iconFg),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.02,
                          ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        subtitle!,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant.withValues(alpha: 0.88),
                              height: 1.4,
                            ),
                      ),
                    ],
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, size: 26, color: chevronColor),
            ],
          ),
        ),
      ),
    );
  }
}
