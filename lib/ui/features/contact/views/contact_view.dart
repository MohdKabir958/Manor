import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/manor_repository.dart';
import '../../../../domain/models/manor_models.dart';
import '../../../core/manor_shell.dart';
import '../../../core/manor_theme.dart';
import '../../../core/manor_widgets.dart';

class ContactView extends StatefulWidget {
  const ContactView({super.key});

  @override
  State<ContactView> createState() => _ContactViewState();
}

class _ContactViewState extends State<ContactView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSubmitting = true);
    try {
      await ManorRepository.instance.submitContactMessage(
        ContactMessage(
          firstName: _firstNameController.text.trim(),
          lastName: _lastNameController.text.trim(),
          email: _emailController.text.trim(),
          phone: _phoneController.text.trim(),
          message: _messageController.text.trim(),
        ),
      );
      if (!mounted) return;
      _formKey.currentState!.reset();
      _firstNameController.clear();
      _lastNameController.clear();
      _emailController.clear();
      _phoneController.clear();
      _messageController.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: ManorColors.darkBg,
          content: Text('Message sent! Thank you for contacting Mahogany Manor.'),
        ),
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ManorShell(
      currentRoute: ManorRoutes.contact,
      showBackButton: true,
      children: [
        SubpageHeroBanner(
          title: 'Contact Us',
          breadcrumbs: const ['Home', 'Contact Us'],
          backgroundImageUrl: ManorRepository.ctaBannerImageUrl,
          onBreadcrumbTap: (_) =>
              Navigator.of(context).popUntil((route) => route.isFirst),
        ),
        Container(
          color: ManorColors.white,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 44),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Send Us a Message Card
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: ManorColors.formBoxBg,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: ManorShadows.bookingForm,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Send Us a Message',
                        style: ManorTypography.heading(fontSize: 28),
                      ),
                      const SizedBox(height: 18),
                      TextFormField(
                        controller: _firstNameController,
                        decoration: const InputDecoration(
                          labelText: 'First Name *',
                          hintText: 'First name',
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'First name is required'
                            : null,
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _lastNameController,
                        decoration: const InputDecoration(
                          labelText: 'Last Name',
                          hintText: 'Last name',
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          labelText: 'Email *',
                          hintText: 'you@example.com',
                        ),
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Email is required';
                          }
                          if (!v.contains('@')) return 'Enter a valid email';
                          return null;
                        },
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          labelText: 'Phone *',
                          hintText: '+1 (800) 796-7755',
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Phone number is required'
                            : null,
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _messageController,
                        maxLines: 5,
                        decoration: const InputDecoration(
                          labelText: 'Message *',
                          hintText: 'How can we help with your stay?',
                          alignLabelWithHint: true,
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Message is required'
                            : null,
                      ),
                      const SizedBox(height: 20),
                      ManorButton(
                        label: _isSubmitting ? 'Sending...' : 'Send Message',
                        fullWidth: true,
                        borderRadius: 5,
                        onPressed: _isSubmitting ? null : _submit,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 28),

              // Contact Information Card
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: ManorColors.darkBg,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: ManorShadows.roomCard,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Contact Information',
                      style: ManorTypography.heading(
                        fontSize: 28,
                        color: ManorColors.white,
                      ),
                    ),
                    const SizedBox(height: 18),
                    _InfoTile(
                      icon: Icons.location_on_outlined,
                      label: 'Address',
                      value: ManorRepository.address,
                    ),
                    const SizedBox(height: 16),
                    _InfoTile(
                      icon: Icons.mail_outline_rounded,
                      label: 'Email',
                      value: ManorRepository.email,
                      onTap: () =>
                          launchManorUrl('mailto:${ManorRepository.email}'),
                    ),
                    const SizedBox(height: 16),
                    _InfoTile(
                      icon: Icons.phone_outlined,
                      label: 'Phone',
                      value: ManorRepository.phoneDisplay,
                      onTap: () => launchManorUrl(ManorRepository.phoneDial),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: const BoxDecoration(
              color: ManorColors.darkCard,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Icon(icon, color: ManorColors.primary, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label.toUpperCase(),
                  style: ManorTypography.body(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: ManorColors.primary,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: ManorTypography.body(
                    fontSize: 15,
                    color: ManorColors.white,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
