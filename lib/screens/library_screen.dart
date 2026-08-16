import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import '../constants/sizes.dart';
import '../constants/spacing.dart';
import '../constants/strings.dart';
import '../theme/colors.dart';
import '../widgets/custom_app_bar.dart';

class _LibraryCategory {
  final IconData icon;
  final String title;
  final Color color;

  const _LibraryCategory({
    required this.icon,
    required this.title,
    required this.color,
  });
}

const _categories = [
  _LibraryCategory(
    icon: Icons.self_improvement_rounded,
    title: AppStrings.libraryGrounding,
    color: AppColors.teal,
  ),
  _LibraryCategory(
    icon: Icons.article_outlined,
    title: AppStrings.libraryArticles,
    color: AppColors.terracotta,
  ),
  _LibraryCategory(
    icon: Icons.folder_open_rounded,
    title: AppStrings.libraryResources,
    color: AppColors.info,
  ),
  _LibraryCategory(
    icon: Icons.support_agent_rounded,
    title: AppStrings.libraryHotlines,
    color: AppColors.error,
  ),
];

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: AppStrings.libraryTitle,
        showBackButton: false,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: AppStrings.librarySearchHint,
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear_rounded),
                          onPressed: () => setState(_searchController.clear),
                        )
                      : null,
                ),
                onChanged: (_) => setState(() {}),
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: AppSpacing.md,
                  mainAxisSpacing: AppSpacing.md,
                  childAspectRatio: 1.1,
                ),
                itemCount: _categories.length,
                itemBuilder: (context, index) =>
                    _CategoryTile(category: _categories[index]),
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: _HotlineFooter(),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  final _LibraryCategory category;

  const _CategoryTile({required this.category});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
        onTap: () => ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text(AppStrings.comingSoon))),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: category.color.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  category.icon,
                  color: category.color,
                  size: AppSizes.iconLg,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                category.title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HotlineFooter extends StatelessWidget {
  const _HotlineFooter();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.error.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
      ),
      child: Row(
        children: [
          const Icon(Icons.phone_in_talk_rounded, color: AppColors.error),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              'In crisis? Call or text ${AppConstants.crisisHotline}, '
              'or text HOME to ${AppConstants.crisisTextLine}.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}
