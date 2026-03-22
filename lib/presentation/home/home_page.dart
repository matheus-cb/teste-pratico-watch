import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/shelf_model.dart';
import '../../registry/widget_registry.dart';
import '../widgets/assistant_chat.dart';
import '../widgets/error_view.dart';
import '../widgets/skeletons/home_skeleton.dart';
import 'home_provider.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  int _currentPage = 1;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(_onTabChanged);
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  void _onTabChanged() {
    if (_tabController.indexIsChanging) return;
    final newPage = _tabController.index + 1;
    if (newPage != _currentPage) {
      setState(() => _currentPage = newPage);
      ref.read(homeProvider.notifier).loadPage(_currentPage);
    }
  }

  @override
  Widget build(BuildContext context) {
    final shelvesAsync = ref.watch(homeProvider);
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: _buildAppBar(
        context,
        colorScheme,
        shelves: shelvesAsync.valueOrNull,
      ),
      body: shelvesAsync.when(
        loading: () => const HomeSkeleton(),
        data: (shelves) {
          if (shelves.isEmpty) {
            return const Center(
              child: Text('Nenhum conteúdo disponível no momento'),
            );
          }

          return AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
            transitionBuilder: (child, animation) =>
                FadeTransition(opacity: animation, child: child),
            child: RefreshIndicator(
              key: const ValueKey('data'),
              onRefresh: () => ref.read(homeProvider.notifier).refresh(),
              child: CustomScrollView(
                slivers: [
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      // Figma: gap 48px entre seções
                      (context, index) => Padding(
                        padding: const EdgeInsets.only(
                            bottom: AppTheme.sectionGap),
                        child: WidgetRegistry.build(shelves[index]),
                      ),
                      childCount: shelves.length,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
        error: (error, _) => ErrorView(
          message: error.toString(),
          onRetry: () => ref.read(homeProvider.notifier).refresh(),
        ),
      ),
    );
  }

  AppBar _buildAppBar(
    BuildContext context,
    ColorScheme colorScheme, {
    List<ShelfModel>? shelves,
  }) {
    return AppBar(
      backgroundColor: AppTheme.scaffoldBg,
      elevation: 0,
      scrolledUnderElevation: 0,
      // Figma: Header, bg #0C0C0C, padding 12px top/bottom, 24px left, 56px right
      leading: Padding(
        padding: const EdgeInsets.only(left: 8),
        child: IconButton(
          icon: const Icon(Icons.menu, color: AppTheme.textPrimary),
          onPressed: () {},
        ),
      ),
      centerTitle: true,
      title: const Text(
        'FNB',
        style: TextStyle(
          color: AppTheme.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.5,
        ),
      ),
      actions: [
        if (shelves != null && shelves.isNotEmpty)
          IconButton(
            icon: const Icon(Icons.auto_awesome, color: AppTheme.textPrimary),
            tooltip: 'Assistente',
            onPressed: () => showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (_) => AssistantChat(shelves: shelves),
            ),
          ),
        // Figma: ícone de usuário à direita
        IconButton(
          icon: const Icon(Icons.person_outline, color: AppTheme.textPrimary),
          onPressed: () {},
        ),
      ],
      bottom: TabBar(
        controller: _tabController,
        indicatorColor: AppTheme.textPrimary,
        indicatorWeight: 3,
        indicatorSize: TabBarIndicatorSize.label,
        labelColor: AppTheme.textPrimary,
        labelStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelColor: AppTheme.textPrimary.withValues(alpha: 0.4),
        unselectedLabelStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        tabs: const [
          Tab(text: 'Futebol'),
          Tab(text: 'NBA'),
          Tab(text: 'F1'),
        ],
      ),
    );
  }

}
