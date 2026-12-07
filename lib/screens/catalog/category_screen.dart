import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../catalog/design_registry.dart';
import '../../theme/app_theme.dart';

/// Lists all designed screens inside one category.
class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key, required this.category});

  final DesignCategory category;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ShadIconButton.ghost(
                icon: const Icon(LucideIcons.chevronLeft),
                onPressed: () => Navigator.of(context).pop(),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(category.name, style: theme.textTheme.h2),
              if (category.description.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.xs),
                Text(category.description, style: theme.textTheme.muted),
              ],
              const SizedBox(height: AppSpacing.lg),
              Expanded(
                child: category.designs.isEmpty
                    ? _EmptyState(icon: category.icon)
                    : ListView.separated(
                        itemCount: category.designs.length,
                        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
                        itemBuilder: (context, i) =>
                            _DesignRow(design: category.designs[i]),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DesignRow extends StatelessWidget {
  const _DesignRow({required this.design});

  final DesignEntry design;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: design.builder)),
      child: ShadCard(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(design.name, style: theme.textTheme.large),
                  if (design.description.isNotEmpty)
                    Text(design.description, style: theme.textTheme.muted),
                ],
              ),
            ),
            design.status == DesignStatus.ready
                ? const ShadBadge(child: Text('Ready'))
                : const ShadBadge.outline(child: Text('Draft')),
            const SizedBox(width: AppSpacing.sm),
            Icon(LucideIcons.chevronRight, size: 18, color: theme.colorScheme.mutedForeground),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 32, color: theme.colorScheme.mutedForeground),
          const SizedBox(height: AppSpacing.sm),
          Text('No designs yet', style: theme.textTheme.large),
          Text('Screens added here will show up in this list.',
              style: theme.textTheme.muted, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
