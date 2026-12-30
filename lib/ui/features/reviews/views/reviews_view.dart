import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/manor_repository.dart';
import '../../../core/manor_shell.dart';
import '../../../core/manor_theme.dart';
import '../../../core/manor_widgets.dart';

class ReviewsView extends StatefulWidget {
  const ReviewsView({super.key});

  @override
  State<ReviewsView> createState() => _ReviewsViewState();
}

class _ReviewsViewState extends State<ReviewsView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _reviewController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _reviewController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSubmitting = true);
    try {
      await ManorRepository.instance.submitReview(
        author: _nameController.text,
        email: _emailController.text,
        content: _reviewController.text,
      );
      if (!mounted) return;
      _formKey.currentState!.reset();
      _nameController.clear();
      _emailController.clear();
      _reviewController.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: ManorColors.darkBg,
          content: Text('Thank you! Your review has been added.'),
        ),
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final reviews = ManorRepository.instance.reviews;

    return ManorShell(
      currentRoute: ManorRoutes.reviews,
      showBackButton: true,
      children: [
        SubpageHeroBanner(
          title: 'Reviews',
          breadcrumbs: const ['Home', 'Reviews'],
          backgroundImageUrl: ManorRepository.heroImageUrl,
          onBreadcrumbTap: (_) =>
              Navigator.of(context).popUntil((route) => route.isFirst),
        ),
        Container(
          color: ManorColors.creamBg,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 48),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SectionHeading(
                eyebrow: 'Guest Stories',
                title: 'All Reviews',
                centered: true,
                titleSize: 34,
              ),
              const SizedBox(height: 26),
              for (final review in reviews)
                Container(
                  margin: const EdgeInsets.only(bottom: 18),
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: ManorColors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: ManorShadows.reviewCard,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.format_quote_rounded,
                        color: ManorColors.primary,
                        size: 32,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        review.author,
                        style: ManorTypography.heading(
                          fontSize: 24,
                          color: ManorColors.headingDark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: List.generate(
                          review.rating,
                          (_) => const Icon(
                            Icons.star_rounded,
                            size: 16,
                            color: ManorColors.starGold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '"${review.content}"',
                        style: ManorTypography.body(
                          fontSize: 15,
                          color: ManorColors.bodyText,
                          height: 1.7,
                        ).copyWith(fontStyle: FontStyle.italic),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 22),

              // Add Reviews Form
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: ManorColors.formBoxBg,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: ManorShadows.bookingForm,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Add Reviews',
                        style: ManorTypography.heading(fontSize: 28),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          labelText: 'Name *',
                          hintText: 'Your name',
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Please enter your name'
                            : null,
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
                            return 'Please enter your email';
                          }
                          if (!v.contains('@')) return 'Enter a valid email';
                          return null;
                        },
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _reviewController,
                        maxLines: 4,
                        decoration: const InputDecoration(
                          labelText: 'Review *',
                          hintText: 'Share your experience at Mahogany Manor...',
                          alignLabelWithHint: true,
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Please write a short review'
                            : null,
                      ),
                      const SizedBox(height: 18),
                      ManorButton(
                        label: _isSubmitting ? 'Submitting...' : 'Submit Reviews',
                        fullWidth: true,
                        borderRadius: 5,
                        onPressed: _isSubmitting ? null : _submit,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
