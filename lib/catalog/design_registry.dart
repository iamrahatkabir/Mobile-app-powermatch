import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Design status shown as a badge in the catalog.
enum DesignStatus { draft, ready }

/// One designed screen.
class DesignEntry {
  const DesignEntry({
    required this.name,
    required this.builder,
    this.description = '',
    this.status = DesignStatus.draft,
  });

  final String name;
  final String description;
  final DesignStatus status;
  final WidgetBuilder builder;
}

/// A group of screens (Home, Jobs, ...).
class DesignCategory {
  const DesignCategory({
    required this.name,
    required this.icon,
    this.description = '',
    this.designs = const [],
  });

  final String name;
  final String description;
  final IconData icon;
  final List<DesignEntry> designs;
}

/// SINGLE SOURCE: every new screen must be registered here.
final List<DesignCategory> designCategories = [
  const DesignCategory(
    name: 'Home',
    icon: LucideIcons.house,
  ),
  const DesignCategory(
    name: 'Jobs',
    icon: LucideIcons.briefcase,
  ),
];
