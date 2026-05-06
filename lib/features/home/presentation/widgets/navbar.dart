import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/providers/theme_provider.dart';
import '../../../../core/utils/responsive.dart';

class Navbar extends ConsumerStatefulWidget {
  final List<GlobalKey> sectionKeys;

  const Navbar({super.key, required this.sectionKeys});

  @override
  NavbarState createState() => NavbarState();
}

class NavbarState extends ConsumerState<Navbar> {
  bool _isScrolled = false;

  @override
  void initState() {
    super.initState();
  }

  void updateScroll(bool scrolled) {
    if (_isScrolled != scrolled) {
      setState(() {
        _isScrolled = scrolled;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.isMobile(context) ? 20 : 60,
        vertical: _isScrolled ? 12 : 24,
      ),
      decoration: BoxDecoration(
        color: _isScrolled
            ? (isDark ? AppColors.darkBg : Colors.white).withOpacity(0.85)
            : Colors.transparent,
        boxShadow: _isScrolled
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ]
            : [],
      ),
      child: Row(
        children: [
          _buildLogo(),
          const Spacer(),
          if (!Responsive.isMobile(context))
            Row(
              children: [
                _navItem("Home", 0),
                _navItem("About", 1),
                _navItem("Skills", 2),
                _navItem("Projects", 3),
                _navItem("Design", 4),
                _navItem("Contact", 6),
              ],
            ),
          const SizedBox(width: 20),
          _buildThemeToggle(themeMode),
          if (Responsive.isMobile(context)) _buildMenuButton(),
          const SizedBox(width: 10),
          _buildAdminLogin(),
        ],
      ),
    );
  }

  Widget _buildLogo() {
    return InkWell(
      onTap: () => context.go('/'),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Text(
          "M.",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildThemeToggle(ThemeMode themeMode) {
    return IconButton(
      icon: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: Icon(
          themeMode == ThemeMode.dark
              ? Icons.light_mode_rounded
              : Icons.dark_mode_rounded,
          key: ValueKey(themeMode),
          color: AppColors.primary,
        ),
      ),
      onPressed: () => ref.read(themeProvider.notifier).toggleTheme(),
    );
  }

  Widget _buildAdminLogin() {
    return IconButton(
      icon: const Icon(
        Icons.admin_panel_settings_rounded,
        color: AppColors.primary,
      ),
      onPressed: () => context.go('/admin/login'),
      tooltip: 'Admin Panel',
    );
  }

  Widget _buildMenuButton() {
    return IconButton(
      icon: const Icon(Icons.notes_rounded, color: AppColors.primary, size: 30),
      onPressed: () {},
    );
  }

  Widget _navItem(String label, int index) {
    return _HoverNavItem(
      label: label,
      onTap: () {
        Scrollable.ensureVisible(
          widget.sectionKeys[index].currentContext!,
          duration: const Duration(milliseconds: 1000),
          curve: Curves.easeInOutQuart,
        );
      },
    );
  }
}

class _HoverNavItem extends StatefulWidget {
  final String label;
  final VoidCallback onTap;

  const _HoverNavItem({required this.label, required this.onTap});

  @override
  State<_HoverNavItem> createState() => _HoverNavItemState();
}

class _HoverNavItemState extends State<_HoverNavItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: InkWell(
        onTap: widget.onTap,
        hoverColor: Colors.transparent,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                  color: _isHovered ? AppColors.primary : null,
                ),
              ),
              const SizedBox(height: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                height: 2,
                width: _isHovered ? 20 : 0,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
