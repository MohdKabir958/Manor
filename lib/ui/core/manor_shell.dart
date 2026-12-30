import 'package:material_ui/material_ui.dart';

import '../../data/repositories/manor_repository.dart';
import 'manor_theme.dart';
import 'manor_widgets.dart';

class ManorRoutes {
  ManorRoutes._();

  static const String splash = '/splash';
  static const String home = '/';
  static const String about = '/about-us';
  static const String rooms = '/rooms';
  static const String categoryRooms = '/category';
  static const String roomDetail = '/room-detail';
  static const String gallery = '/gallery';
  static const String reviews = '/allreviews';
  static const String contact = '/contact-us';
  static const String privacy = '/privacy-policy';
  static const String terms = '/terms-conditions';
}

/// Shared app shell featuring a clean sticky top header (no hamburger),
/// a persistent 5-tab Dark Navy bottom navigation bar, floating "Go To Top"
/// indicator, and the Mahogany Manor footer.
class ManorShell extends StatefulWidget {
  const ManorShell({
    super.key,
    required this.currentRoute,
    required this.children,
    this.showBackButton = false,
    this.scrollController,
  });

  final String currentRoute;
  final List<Widget> children;
  final bool showBackButton;
  final ScrollController? scrollController;

  @override
  State<ManorShell> createState() => _ManorShellState();
}

class _ManorShellState extends State<ManorShell> {
  late final ScrollController _scrollController;
  bool _ownsController = false;
  bool _isScrolled = false;
  bool _showGoToTop = false;

  static const List<({String label, String route, IconData icon, IconData activeIcon})>
      _navTabs = [
    (
      label: 'Home',
      route: ManorRoutes.home,
      icon: Icons.home_outlined,
      activeIcon: Icons.home_rounded,
    ),
    (
      label: 'About',
      route: ManorRoutes.about,
      icon: Icons.info_outline_rounded,
      activeIcon: Icons.info_rounded,
    ),
    (
      label: 'Rooms',
      route: ManorRoutes.rooms,
      icon: Icons.bed_outlined,
      activeIcon: Icons.bed_rounded,
    ),
    (
      label: 'Gallery',
      route: ManorRoutes.gallery,
      icon: Icons.photo_library_outlined,
      activeIcon: Icons.photo_library_rounded,
    ),
    (
      label: 'Contact',
      route: ManorRoutes.contact,
      icon: Icons.mail_outline_rounded,
      activeIcon: Icons.mail_rounded,
    ),
  ];

  int get _selectedIndex {
    final idx = _navTabs.indexWhere((tab) => tab.route == widget.currentRoute);
    return idx >= 0 ? idx : 0;
  }

  @override
  void initState() {
    super.initState();
    if (widget.scrollController != null) {
      _scrollController = widget.scrollController!;
    } else {
      _scrollController = ScrollController();
      _ownsController = true;
    }
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    if (_ownsController) {
      _scrollController.dispose();
    }
    super.dispose();
  }

  void _onScroll() {
    final offset = _scrollController.hasClients ? _scrollController.offset : 0.0;
    final scrolled = offset > 40;
    final showTop = offset > 320;
    if (scrolled != _isScrolled || showTop != _showGoToTop) {
      setState(() {
        _isScrolled = scrolled;
        _showGoToTop = showTop;
      });
    }
  }

  void _navigate(String route) {
    if (route == widget.currentRoute && !widget.showBackButton) {
      _scrollToTop();
      return;
    }
    final nav = Navigator.of(context);
    if (route == ManorRoutes.home) {
      nav.pushNamedAndRemoveUntil(ManorRoutes.home, (_) => false);
    } else {
      nav.pushNamedAndRemoveUntil(
        route,
        (r) => r.settings.name == ManorRoutes.home,
      );
    }
  }

  void _scrollToTop() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: ManorColors.white,
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ...widget.children,
                ManorFooter(onNavigate: _navigate),
              ],
            ),
          ),

          // Transparent top bar -> sticky #252638 header on scroll (no hamburger)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              padding: EdgeInsets.fromLTRB(16, topPadding + 10, 12, 10),
              decoration: BoxDecoration(
                color: _isScrolled ? ManorColors.darkBg : Colors.transparent,
                boxShadow: _isScrolled ? ManorShadows.stickyHeader : null,
              ),
              child: Row(
                children: [
                  if (widget.showBackButton && Navigator.of(context).canPop())
                    IconButton(
                      onPressed: () => Navigator.of(context).maybePop(),
                      icon: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: ManorColors.white,
                        size: 20,
                      ),
                      tooltip: 'Back',
                    ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => _navigate(ManorRoutes.home),
                      child: Text(
                        ManorRepository.brandName,
                        style: ManorTypography.logo(fontSize: 30),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => launchManorUrl(ManorRepository.phoneDial),
                    icon: const Icon(
                      Icons.phone_outlined,
                      color: ManorColors.white,
                      size: 23,
                    ),
                    tooltip: 'Call ${ManorRepository.phoneDisplay}',
                  ),
                ],
              ),
            ),
          ),

          // Floating vertical "Go To Top" indicator positioned above bottom nav bar
          if (_showGoToTop)
            Positioned(
              right: 10,
              bottom: 20,
              child: GestureDetector(
                onTap: _scrollToTop,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
                  decoration: BoxDecoration(
                    color: ManorColors.darkBg.withValues(alpha: 0.92),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: ManorColors.whiteSubtle),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.keyboard_arrow_up_rounded,
                        color: ManorColors.primary,
                        size: 18,
                      ),
                      RotatedBox(
                        quarterTurns: 3,
                        child: Text(
                          'GO TO TOP',
                          style: ManorTypography.body(
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                            color: ManorColors.white,
                            height: 1.0,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: _ManorBottomNavBar(
        tabs: _navTabs,
        selectedIndex: _selectedIndex,
        onTap: (index) => _navigate(_navTabs[index].route),
      ),
    );
  }
}

class _ManorBottomNavBar extends StatelessWidget {
  const _ManorBottomNavBar({
    required this.tabs,
    required this.selectedIndex,
    required this.onTap,
  });

  final List<({String label, String route, IconData icon, IconData activeIcon})>
      tabs;
  final int selectedIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: ManorColors.darkBg,
        border: Border(
          top: BorderSide(color: ManorColors.whiteDivider, width: 1),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x28000000),
            blurRadius: 12,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: List.generate(tabs.length, (index) {
              final tab = tabs[index];
              final isSelected = index == selectedIndex;
              final color =
                  isSelected ? ManorColors.primary : ManorColors.footerMuted;

              return Expanded(
                child: InkWell(
                  onTap: () => onTap(index),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        width: isSelected ? 22 : 0,
                        height: 2.5,
                        margin: const EdgeInsets.only(bottom: 5),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? ManorColors.primary
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      Icon(
                        isSelected ? tab.activeIcon : tab.icon,
                        size: 22,
                        color: color,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        tab.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: ManorTypography.body(
                          fontSize: 11,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.w400,
                          color: color,
                          height: 1.1,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

/// Exact `#252638` footer + `#202130` copyright bar from mmanor.ca.
class ManorFooter extends StatelessWidget {
  const ManorFooter({
    super.key,
    required this.onNavigate,
  });

  final ValueChanged<String> onNavigate;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          color: ManorColors.darkBg,
          padding: const EdgeInsets.fromLTRB(22, 48, 22, 36),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Column 1: Brand
              Text(
                ManorRepository.brandName,
                style: ManorTypography.logo(fontSize: 38),
              ),
              const SizedBox(height: 14),
              Text(
                ManorRepository.aboutSummary,
                style: ManorTypography.body(
                  fontSize: 14.5,
                  color: ManorColors.footerMuted,
                  height: 1.7,
                ),
              ),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: () => onNavigate(ManorRoutes.about),
                child: Text(
                  'Read More',
                  style: ManorTypography.body(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w500,
                    color: ManorColors.primary,
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Column 2: Links
              Text(
                'Links',
                style: ManorTypography.heading(
                  fontSize: 24,
                  color: ManorColors.white,
                ),
              ),
              const SizedBox(height: 12),
              _FooterLink(
                label: 'About Us',
                onTap: () => onNavigate(ManorRoutes.about),
              ),
              _FooterLink(
                label: 'Rooms',
                onTap: () => onNavigate(ManorRoutes.rooms),
              ),
              _FooterLink(
                label: 'Gallery',
                onTap: () => onNavigate(ManorRoutes.gallery),
              ),
              _FooterLink(
                label: 'Contact Us',
                onTap: () => onNavigate(ManorRoutes.contact),
              ),
              const SizedBox(height: 28),

              // Column 3: Contact Us
              Text(
                'Contact Us',
                style: ManorTypography.heading(
                  fontSize: 24,
                  color: ManorColors.white,
                ),
              ),
              const SizedBox(height: 12),
              _FooterContactRow(
                icon: Icons.location_on_outlined,
                text: ManorRepository.address,
              ),
              const SizedBox(height: 10),
              _FooterContactRow(
                icon: Icons.mail_outline_rounded,
                text: ManorRepository.email,
                onTap: () => launchManorUrl('mailto:${ManorRepository.email}'),
              ),
              const SizedBox(height: 10),
              _FooterContactRow(
                icon: Icons.phone_outlined,
                text: ManorRepository.phoneDisplay,
                onTap: () => launchManorUrl(ManorRepository.phoneDial),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _SocialCircleButton(
                    icon: Icons.facebook_rounded,
                    tooltip: 'Facebook',
                    onTap: () => launchManorUrl(ManorRepository.facebookUrl),
                  ),
                  const SizedBox(width: 10),
                  _SocialCircleButton(
                    icon: Icons.alternate_email_rounded,
                    tooltip: 'X',
                    onTap: () => launchManorUrl(ManorRepository.twitterUrl),
                  ),
                  const SizedBox(width: 10),
                  _SocialCircleButton(
                    icon: Icons.work_outline_rounded,
                    tooltip: 'LinkedIn',
                    onTap: () => launchManorUrl(ManorRepository.linkedInUrl),
                  ),
                ],
              ),
              const SizedBox(height: 28),

              // Column 4: Legal
              Text(
                'Legal',
                style: ManorTypography.heading(
                  fontSize: 24,
                  color: ManorColors.white,
                ),
              ),
              const SizedBox(height: 12),
              _FooterLink(
                label: 'Privacy Policy',
                onTap: () => onNavigate(ManorRoutes.privacy),
              ),
              _FooterLink(
                label: 'Terms & Conditions',
                onTap: () => onNavigate(ManorRoutes.terms),
              ),
            ],
          ),
        ),
        Container(
          color: ManorColors.footerBottom,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Text(
            'Copyright 2026 by Mmanor All Right Reserved. Design by ApexWebsoft',
            textAlign: TextAlign.center,
            style: ManorTypography.body(
              fontSize: 13,
              color: ManorColors.footerMuted,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}

class _FooterLink extends StatelessWidget {
  const _FooterLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Text(
          label,
          style: ManorTypography.body(
            fontSize: 14.5,
            color: ManorColors.footerMuted,
            height: 1.4,
          ),
        ),
      ),
    );
  }
}

class _FooterContactRow extends StatelessWidget {
  const _FooterContactRow({
    required this.icon,
    required this.text,
    this.onTap,
  });

  final IconData icon;
  final String text;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: ManorColors.primary, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: ManorTypography.body(
                fontSize: 14.5,
                color: ManorColors.footerMuted,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SocialCircleButton extends StatelessWidget {
  const _SocialCircleButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: ManorColors.whiteSubtle),
          ),
          alignment: Alignment.center,
          child: Icon(icon, color: ManorColors.white, size: 18),
        ),
      ),
    );
  }
}
