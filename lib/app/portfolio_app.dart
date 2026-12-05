import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:web/web.dart' as web;

import 'app_theme.dart';
import '../utils/app_colors.dart';
import 'portfolio_routes.dart';
import '../widgets/navbar.dart';

import '../screens/home_screen.dart';
import '../screens/about_screen.dart' deferred as about;
import '../screens/skills_screen.dart' deferred as skills;
import '../screens/services_screen.dart' deferred as services;
import '../screens/courses_screen.dart' deferred as courses;
import '../screens/projects_screen.dart' deferred as projects;
import '../screens/automation_screen.dart' deferred as automation;
import '../screens/contact_screen.dart' deferred as contact;
import '../screens/legal_screen.dart';
import '../screens/admin_orders_screen.dart';
import '../screens/sromik_sathi_screen.dart';

class PortfolioApp extends StatefulWidget {
  final bool initialDarkMode;

  const PortfolioApp({
    super.key,
    required this.initialDarkMode,
  });

  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  /// Same order as [PortfolioNavbar.navItems].
  static const List<String> _paths = PortfolioRoutes.paths;

  static const String _homeTitle =
      'Md Jahangir Alam | Flutter Developer & AI Automation Specialist';

  late bool _isDarkMode;
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _isDarkMode = widget.initialDarkMode;
    _router = _createRouter();
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  GoRouter _createRouter() {
    return GoRouter(
      initialLocation: '/',
      // Normalize trailing slashes to the registered route path.
      redirect: (context, state) =>
          PortfolioRoutes.redirect(state.uri.path),
      routes: [
        ShellRoute(
          builder: (context, state, child) {
            return _PortfolioShell(
              onThemeChanged: _setDarkMode,
              onNavigate: _navigateTo,
              child: child,
            );
          },
          routes: [
            GoRoute(
              path: '/admin/orders',
              pageBuilder: (context, state) => _page(
                state,
                'Learning Store Admin | Md Jahangir Alam',
                const AdminOrdersScreen(),
              ),
            ),
            GoRoute(
              path: '/',
              pageBuilder: (context, state) => _page(
                state,
                _homeTitle,
                HomeScreen(
                  onViewProjects: () => _navigateTo('Projects'),
                  onContact: () => _navigateTo('Contact'),
                  onNavigate: _navigateTo,
                ),
              ),
            ),
            GoRoute(
              path: '/about',
              pageBuilder: (context, state) => _page(
                state,
                'About | Md Jahangir Alam',
                _DeferredScreen(
                  loadLibrary: about.loadLibrary,
                  builder: (_) => about.AboutScreen(
                    onNavigate: _navigateTo,
                  ),
                ),
              ),
            ),
            GoRoute(
              path: '/skills',
              pageBuilder: (context, state) => _page(
                state,
                'Skills | Md Jahangir Alam',
                _DeferredScreen(
                  loadLibrary: skills.loadLibrary,
                  builder: (_) => skills.SkillsScreen(
                    onNavigate: _navigateTo,
                  ),
                ),
              ),
            ),
            GoRoute(
              path: '/services',
              pageBuilder: (context, state) => _page(
                state,
                'Services | Md Jahangir Alam',
                _DeferredScreen(
                  loadLibrary: services.loadLibrary,
                  builder: (_) => services.ServicesScreen(
                    onNavigate: _navigateTo,
                  ),
                ),
              ),
            ),
            GoRoute(
              path: '/courses',
              pageBuilder: (context, state) => _page(
                state,
                'Courses & Books | Md Jahangir Alam',
                _DeferredScreen(
                  loadLibrary: courses.loadLibrary,
                  builder: (_) => courses.CoursesScreen(
                    onNavigate: _navigateTo,
                  ),
                ),
              ),
            ),
            GoRoute(
              path: '/projects',
              pageBuilder: (context, state) => _page(
                state,
                'Projects | Md Jahangir Alam',
                _DeferredScreen(
                  loadLibrary: projects.loadLibrary,
                  builder: (_) => projects.ProjectsScreen(
                    onNavigate: _navigateTo,
                  ),
                ),
              ),
            ),
            GoRoute(
              path: '/sromik-sathi',
              pageBuilder: (context, state) => _page(
                state,
                'শ্রমিক সাথী | Official App Website',
                SromikSathiScreen(onNavigate: _navigateTo),
              ),
            ),
            GoRoute(
              path: '/automation',
              pageBuilder: (context, state) => _page(
                state,
                'Automation | Md Jahangir Alam',
                _DeferredScreen(
                  loadLibrary: automation.loadLibrary,
                  builder: (_) => automation.AutomationScreen(
                    onNavigate: _navigateTo,
                  ),
                ),
              ),
            ),

            GoRoute(
              path: '/privacy-policy',
              pageBuilder: (context, state) => _page(
                state,
                'Privacy Policy | Md Jahangir Alam',
                LegalScreen(
                  pageType: LegalPageType.privacyPolicy,
                  onNavigate: _navigateTo,
                ),
              ),
            ),
            GoRoute(
              path: '/terms-and-conditions',
              pageBuilder: (context, state) => _page(
                state,
                'Terms & Conditions | Md Jahangir Alam',
                LegalScreen(
                  pageType: LegalPageType.termsAndConditions,
                  onNavigate: _navigateTo,
                ),
              ),
            ),
            GoRoute(
              path: '/disclaimer',
              pageBuilder: (context, state) => _page(
                state,
                'Disclaimer | Md Jahangir Alam',
                LegalScreen(
                  pageType: LegalPageType.disclaimer,
                  onNavigate: _navigateTo,
                ),
              ),
            ),
            GoRoute(
              path: '/contact',
              pageBuilder: (context, state) => _page(
                state,
                'Contact | Md Jahangir Alam',
                _DeferredScreen(
                  loadLibrary: contact.loadLibrary,
                  builder: (_) => contact.ContactScreen(
                    onNavigate: _navigateTo,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// A page without a transition, with the browser tab title set.
  Page<void> _page(GoRouterState state, String title, Widget child) {
    return NoTransitionPage<void>(
      key: state.pageKey,
      child: Title(
        title: title,
        color: AppColors.primary,
        child: child,
      ),
    );
  }

  void _navigateTo(String item) {
    final path = PortfolioRoutes.pathForNavigation(
      item,
      PortfolioNavbar.navItems,
    );
    if (path != null) _router.go(path);
  }

  Future<void> _saveThemePreference(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', value);
  }

  void _setDarkMode(bool value) {
    if (_isDarkMode == value) return;

    setState(() {
      _isDarkMode = value;
    });

    _saveThemePreference(value);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Md Jahangir Alam | Portfolio',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      routerConfig: _router,
    );
  }
}

/// Navbar + pull-to-refresh around the current page.
class _PortfolioShell extends StatefulWidget {
  final ValueChanged<bool> onThemeChanged;
  final ValueChanged<String> onNavigate;
  final Widget child;

  const _PortfolioShell({
    required this.onThemeChanged,
    required this.onNavigate,
    required this.child,
  });

  @override
  State<_PortfolioShell> createState() => _PortfolioShellState();
}

class _PortfolioShellState extends State<_PortfolioShell> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void _reloadToHome() {
    // document.baseURI respects Firebase '/' and GitHub Pages '/myportfolio/'.
    web.window.location.assign(web.document.baseURI);
  }

  Future<void> _refreshPage() async {
    web.window.location.reload();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      key: _scaffoldKey,
      endDrawer: PortfolioNavigationDrawer(
        onNavigate: widget.onNavigate,
        onLogoPressed: _reloadToHome,
      ),
      drawerEnableOpenDragGesture: false,
      body: SafeArea(
        child: Column(
          children: [
            PortfolioNavbar(
              isDarkMode: theme.brightness == Brightness.dark,
              onThemeChanged: widget.onThemeChanged,
              onNavigate: widget.onNavigate,
              onMenuPressed: () =>
                  _scaffoldKey.currentState?.openEndDrawer(),
              onLogoPressed: _reloadToHome,
            ),
            Expanded(
              child: ScrollConfiguration(
                behavior: const _RefreshScrollBehavior(),
                child: RefreshIndicator(
                  onRefresh: _refreshPage,
                  color: theme.colorScheme.primary,
                  backgroundColor: theme.cardColor,
                  strokeWidth: 3,
                  displacement: 55,
                  // Lets visitors select and copy text on every page
                  // (mouse drag on desktop, long-press on mobile).
                  child: SelectionArea(
                    // Always show Flutter's own Copy / Select all menu
                    // (right-click on desktop, long-press / double-tap on mobile).
                    contextMenuBuilder: (context, selectableRegionState) {
                      return AdaptiveTextSelectionToolbar.selectableRegion(
                        selectableRegionState: selectableRegionState,
                      );
                    },
                    child: widget.child,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RefreshScrollBehavior extends MaterialScrollBehavior {
  const _RefreshScrollBehavior();

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const AlwaysScrollableScrollPhysics(
      parent: BouncingScrollPhysics(),
    );
  }
}

/// Loads a deferred library the first time a page is opened, then shows it.
class _DeferredScreen extends StatefulWidget {
  final Future<void> Function() loadLibrary;
  final WidgetBuilder builder;

  const _DeferredScreen({
    required this.loadLibrary,
    required this.builder,
  });

  @override
  State<_DeferredScreen> createState() => _DeferredScreenState();
}

class _DeferredScreenState extends State<_DeferredScreen> {
  late final Future<void> _future = widget.loadLibrary();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                'Could not load this page. Please refresh and try again.',
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        if (snapshot.connectionState == ConnectionState.done) {
          return widget.builder(context);
        }

        return const Center(child: CircularProgressIndicator());
      },
    );
  }
}
