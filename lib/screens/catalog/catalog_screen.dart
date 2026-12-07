import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../catalog/design_registry.dart';
import '../../theme/app_theme.dart';
import 'category_screen.dart';

/// App start screen: grid of design categories (Home, Jobs, ...).
class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final total = designCategories.fold<int>(0, (sum, c) => sum + c.designs.length);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, AppSpacing.md),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('PowerMatch · Design catalog', style: theme.textTheme.muted),
                    const SizedBox(height: AppSpacing.xs),
                    Text('Screens', style: theme.textTheme.h2),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      '${designCategories.length} categories · $total designs',
                      style: theme.textTheme.muted,
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg, 0, AppSpacing.lg, AppSpacing.lg),
              sliver: SliverGrid.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: AppSpacing.md,
                  crossAxisSpacing: AppSpacing.md,
                  childAspectRatio: 0.95,
                ),
                itemCount: designCategories.length,
                itemBuilder: (context, i) => _CategoryTile(category: designCategories[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({required this.category});

  final DesignCategory category;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final count = category.designs.length;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => CategoryScreen(category: category)),
      ),
      child: ShadCard(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: theme.colorScheme.muted,
                borderRadius: theme.radius,
              ),
              child: Icon(category.icon, size: 20, color: theme.colorScheme.foreground),
            ),
            const Spacer(),
            Text(category.name, style: theme.textTheme.large),
            if (category.description.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(
                category.description,
                style: theme.textTheme.muted,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            const SizedBox(height: AppSpacing.sm),
            count == 0
                ? const ShadBadge.outline(child: Text('Not started'))
                : ShadBadge.secondary(
                    child: Text('$count ${count == 1 ? 'screen' : 'screens'}')),
          ],
        ),
      ),
    );
  }
}
