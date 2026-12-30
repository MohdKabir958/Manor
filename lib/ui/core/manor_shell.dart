import 'package:material_ui/material_ui.dart';

import '../../data/repositories/manor_repository.dart';
import 'manor_theme.dart';
import 'manor_widgets.dart';

class ManorRoutes {
  ManorRoutes._();

  static const String home = '/';
  static const String about = '/about-us';
  static const String rooms = '/rooms';
  static const String categoryRooms = '/category';
  static const String roomDetail = '/room-detail';
  static const String gallery = '/gallery';
  static const String blog = '/blog';
  static const String blogDetail = '/blog-detail';
  static const String reviews = '/allreviews';
  static const String contact = '/contact-us';
  static const String privacy = '/privacy-policy';
  static const String terms = '/terms-conditions';
}

/// Shared shell replicating the mmanor.ca header, right-side mobile drawer,
/// floating "Go To Top" indicator, and footer.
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
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  late final ScrollController _scrollController;
  bool _ownsController = false;
  bool _isScrolled = false;
  bool _showGoToTop = false;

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
    Navigator.of(context).popUntil((r) => r.isFirst);
    if (route != ManorRoutes.home) {
      Navigator.of(context).pushNamed(route);
    }
  }

  void _navigateFromDrawer(String route) {
    Navigator.of(context).pop(); // close drawer
    if (route == widget.currentRoute) return;
    _navigate(route);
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
      key: _scaffoldKey,
      backgroundColor: ManorColors.white,
      drawerScrimColor: ManorColors.drawerScrim,
      endDrawer: _ManorMobileDrawer(
        currentRoute: widget.currentRoute,
        onNavigate: _navigateFromDrawer,
      ),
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

          // Transparent top bar -> sticky #252638 header on scroll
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
                    onPressed: () => _scaffoldKey.currentState?.openEndDrawer(),
                    icon: const Icon(
                      Icons.menu_rounded,
                      color: ManorColors.white,
                      size: 30,
                    ),
                    tooltip: 'Open Menu',
                  ),
                ],
              ),
            ),
          ),

          // Floating vertical "Go To Top" indicator matching the website
          if (_showGoToTop)
            Positioned(
              right: 8,
              bottom: 36,
              child: GestureDetector(
                onTap: _scrollToTop,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
                  decoration: BoxDecoration(
                    color: ManorColors.darkBg.withValues(alpha: 0.9),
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
    );
  }
}

class _ManorMobileDrawer extends StatelessWidget {
  const _ManorMobileDrawer({
    required this.currentRoute,
    required this.onNavigate,
  });

  final String currentRoute;
  final ValueChanged<String> onNavigate;

  static const List<({String label, String route})> _items = [
    (label: 'Home', route: ManorRoutes.home),
    (label: 'About us', route: ManorRoutes.about),
    (label: 'Rooms', route: ManorRoutes.rooms),
    (label: 'Gallery', route: ManorRoutes.gallery),
    (label: 'Blog', route: ManorRoutes.blog),
    (label: 'Contact', route: ManorRoutes.contact),
  ];

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 300,
      backgroundColor: ManorColors.drawerBg,
      shape: const RoundedRectangleBorder(),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 18, 12, 18),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      ManorRepository.brandName,
                      style: ManorTypography.logo(fontSize: 32),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded, color: ManorColors.white),
                  ),
                ],
              ),
            ),
            const Divider(color: ManorColors.whiteDivider, height: 1),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  for (final item in _items)
                    Container(
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: ManorColors.whiteDivider),
                        ),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 22,
                          vertical: 4,
                        ),
                        title: Text(
                          item.label.toUpperCase(),
                          style: ManorTypography.button(
                            fontSize: 13.5,
                            color: currentRoute == item.route
                                ? ManorColors.primary
                                : ManorColors.white,
                            fontWeight: currentRoute == item.route
                                ? FontWeight.w700
                                : FontWeight.w500,
                          ),
                        ),
                        trailing: currentRoute == item.route
                            ? const Icon(
                                Icons.circle,
                                size: 8,
                                color: ManorColors.primary,
                              )
                            : null,
                        onTap: () => onNavigate(item.route),
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.all(22),
                    child: ManorButton(
                      label: 'Book Your Stay',
                      isPill: true,
                      fullWidth: true,
                      onPressed: () => onNavigate(ManorRoutes.contact),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 8, 22, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ManorRepository.phoneDisplay,
                    style: ManorTypography.body(
                      fontSize: 13.5,
                      color: ManorColors.footerMuted,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    ManorRepository.email,
                    style: ManorTypography.body(
                      fontSize: 13,
                      color: ManorColors.footerMuted,
                    ),
                  ),
                ],
              ),
            ),
          ],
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
              _FooterLink(label: 'About Us', onTap: () => onNavigate(ManorRoutes.about)),
              _FooterLink(label: 'Rooms', onTap: () => onNavigate(ManorRoutes.rooms)),
              _FooterLink(label: 'Gallery', onTap: () => onNavigate(ManorRoutes.gallery)),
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
