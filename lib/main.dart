import 'package:flutter/material.dart';

void main() {
  runApp(const StudyResourceApp());
}

class StudyResourceApp extends StatelessWidget {
  const StudyResourceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tech Study Hub',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const ResourceCatalogScreen(),
    );
  }
}

/// Data model representing each item displayed in the Card
class LearningModule {
  final String title;
  final String description;
  final String category;
  final IconData icon;
  final Color accentColor;

  const LearningModule({
    required this.title,
    required this.description,
    required this.category,
    required this.icon,
    required this.accentColor,
  });
}

class ResourceCatalogScreen extends StatefulWidget {
  const ResourceCatalogScreen({super.key});

  @override
  State<ResourceCatalogScreen> createState() => _ResourceCatalogScreenState();
}

class _ResourceCatalogScreenState extends State<ResourceCatalogScreen> {
  // Toggle state between ListView and GridView
  bool _isGridView = false;

  // Sample dataset (no sensitive or hard-coded private data)
  final List<LearningModule> _modules = const [
    LearningModule(
      title: 'Flutter Layouts & Flex',
      description:
      'Master Rows, Columns, Expanded, and Flexible widgets to prevent pixel overflow across devices.',
      category: 'UI Fundamentals',
      icon: Icons.dashboard_customize_rounded,
      accentColor: Colors.indigo,
    ),
    LearningModule(
      title: 'Material Design 3',
      description:
      'Apply consistent padding, elevation, typography hierarchy, and accessible color contrast.',
      category: 'Design Systems',
      icon: Icons.palette_rounded,
      accentColor: Colors.teal,
    ),
    LearningModule(
      title: 'State Management Basics',
      description:
      'Understand StatefulWidget, setState(), and lifting state up for interactive user interfaces.',
      category: 'Architecture',
      icon: Icons.sync_alt_rounded,
      accentColor: Colors.deepOrange,
    ),
    LearningModule(
      title: 'Responsive Breakpoints',
      description:
      'Use LayoutBuilder and MediaQuery to adapt mobile lists into multi-column tablet or web grids.',
      category: 'Adaptive UI',
      icon: Icons.devices_rounded,
      accentColor: Colors.purple,
    ),
    LearningModule(
      title: 'Accessible App Design',
      description:
      'Support dynamic text scaling, semantic labels for screen readers, and 48dp minimum touch targets.',
      category: 'Inclusivity',
      icon: Icons.accessibility_new_rounded,
      accentColor: Colors.blue,
    ),
    LearningModule(
      title: 'Git Version Control',
      description:
      'Track UI iterations cleanly with atomic commits, descriptive messages, and feature branches.',
      category: 'DevOps',
      icon: Icons.account_tree_rounded,
      accentColor: Colors.green,
    ),
  ];

  void _handleModuleAction(LearningModule module) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Opened module: ${module.title}'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('UI & Flutter Modules'),
        centerTitle: false,
        actions: [
          // Toggle button to switch between ListView and GridView
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: IconButton.filledTonal(
              tooltip: _isGridView ? 'Switch to List View' : 'Switch to Grid View',
              icon: Icon(_isGridView ? Icons.view_list_rounded : Icons.grid_view_rounded),
              onPressed: () {
                setState(() {
                  _isGridView = !_isGridView;
                });
              },
            ),
          ),
        ],
      ),
      // LayoutBuilder ensures responsiveness across screen widths and orientations
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Determine responsive column count based on available screen width
          final int crossAxisCount = constraints.maxWidth >= 900
              ? 3
              : constraints.maxWidth >= 600
              ? 2
              : 1;

          // If GridView is toggled ON, force at least 2 columns on mobile so the grid effect is visible
          final int effectiveGridColumns =
          constraints.maxWidth < 600 ? 2 : crossAxisCount;

          if (_isGridView) {
            return GridView.builder(
              padding: const EdgeInsets.all(16.0),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: effectiveGridColumns,
                crossAxisSpacing: 12.0,
                mainAxisSpacing: 12.0,
                // Adjust aspect ratio based on screen width to prevent vertical overflow
                childAspectRatio: constraints.maxWidth < 600 ? 0.72 : 1.05,
              ),
              itemCount: _modules.length,
              itemBuilder: (context, index) {
                return ReusableModuleCard(
                  module: _modules[index],
                  isCompactGrid: constraints.maxWidth < 600,
                  onActionPressed: () => _handleModuleAction(_modules[index]),
                );
              },
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16.0),
            itemCount: _modules.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: ReusableModuleCard(
                  module: _modules[index],
                  isCompactGrid: false,
                  onActionPressed: () => _handleModuleAction(_modules[index]),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

/// Reusable Card Widget containing:
/// 1. Image/Icon header
/// 2. Title & Category badge
/// 3. Description (with overflow handling)
/// 4. Action button
class ReusableModuleCard extends StatelessWidget {
  final LearningModule module;
  final bool isCompactGrid;
  final VoidCallback onActionPressed;

  const ReusableModuleCard({
    super.key,
    required this.module,
    required this.isCompactGrid,
    required this.onActionPressed,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colorScheme.outlineVariant, width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // 1. Icon Header & Category Tag
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: module.accentColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    module.icon,
                    color: module.accentColor,
                    size: 28,
                    semanticLabel: '${module.title} icon',
                  ),
                ),
                if (!isCompactGrid)
                  Chip(
                    label: Text(
                      module.category,
                      style: textTheme.labelSmall,
                    ),
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),
            const SizedBox(height: 12),

            // 2. Title (Typography Hierarchy)
            Text(
              module.title,
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              maxLines: isCompactGrid ? 2 : 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 6),

            // 3. Description (Flexible prevents overflow inside GridView)
            if (isCompactGrid)
              Expanded(
                child: Text(
                  module.description,
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              )
            else
              Text(
                module.description,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),

            const SizedBox(height: 12),

            // 4. Action Button (Minimum 48dp touch target)
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton.tonalIcon(
                onPressed: onActionPressed,
                icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                label: const Text('Explore'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}