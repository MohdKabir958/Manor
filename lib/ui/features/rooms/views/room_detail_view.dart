import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/manor_repository.dart';
import '../../../../domain/models/manor_models.dart';
import '../../../core/manor_shell.dart';
import '../../../core/manor_theme.dart';
import '../../../core/manor_widgets.dart';

class RoomDetailView extends StatefulWidget {
  const RoomDetailView({
    super.key,
    required this.room,
  });

  final ManorRoom room;

  @override
  State<RoomDetailView> createState() => _RoomDetailViewState();
}

class _RoomDetailViewState extends State<RoomDetailView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  DateTime? _checkIn;
  DateTime? _checkOut;
  int _adults = 2;
  int _children = 0;
  bool _isSubmitting = false;

  static final DateFormat _dateFormat = DateFormat('MMM d, yyyy');

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _pickDate({required bool isCheckIn}) async {
    final now = DateTime.now();
    final initial = isCheckIn
        ? (_checkIn ?? now.add(const Duration(days: 1)))
        : (_checkOut ?? (_checkIn ?? now).add(const Duration(days: 2)));
    final first = isCheckIn
        ? now
        : (_checkIn ?? now).add(const Duration(days: 1));

    final picked = await showDatePicker(
      context: context,
      initialDate: initial.isBefore(first) ? first : initial,
      firstDate: first,
      lastDate: now.add(const Duration(days: 730)),
    );
    if (picked == null) return;

    setState(() {
      if (isCheckIn) {
        _checkIn = picked;
        if (_checkOut != null && !_checkOut!.isAfter(picked)) {
          _checkOut = picked.add(const Duration(days: 1));
        }
      } else {
        _checkOut = picked;
      }
    });
  }

  Future<void> _submitInquiry() async {
    if (!_formKey.currentState!.validate()) return;
    if (_checkIn == null || _checkOut == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select both check-in and check-out dates.'),
        ),
      );
      return;
    }

    setState(() => _isSubmitting = true);
    try {
      await ManorRepository.instance.submitBookingInquiry(
        BookingInquiry(
          roomName: widget.room.name,
          name: _nameController.text.trim(),
          email: _emailController.text.trim(),
          phone: _phoneController.text.trim(),
          checkIn: _checkIn!,
          checkOut: _checkOut!,
          adults: _adults,
          children: _children,
        ),
      );
      if (!mounted) return;
      _formKey.currentState!.reset();
      _nameController.clear();
      _emailController.clear();
      _phoneController.clear();
      setState(() {
        _checkIn = null;
        _checkOut = null;
        _adults = 2;
        _children = 0;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: ManorColors.darkBg,
          content: Text(
            'Inquiry sent for ${widget.room.name}! Our hosts will contact you shortly.',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  IconData _amenityIcon(String amenity) {
    final lower = amenity.toLowerCase();
    if (lower.contains('wifi')) return Icons.wifi_rounded;
    if (lower.contains('tv')) return Icons.tv_rounded;
    if (lower.contains('deck') || lower.contains('garden')) {
      return Icons.deck_outlined;
    }
    if (lower.contains('laundry')) return Icons.local_laundry_service_outlined;
    return Icons.check_circle_outline_rounded;
  }

  @override
  Widget build(BuildContext context) {
    final room = widget.room;

    return ManorShell(
      currentRoute: ManorRoutes.rooms,
      showBackButton: true,
      children: [
        SubpageHeroBanner(
          title: room.name,
          breadcrumbs: ['Home', 'Rooms', room.name],
          backgroundImageUrl: room.imageUrl,
          onBreadcrumbTap: (index) {
            if (index == 0) {
              Navigator.of(context).popUntil((route) => route.isFirst);
            } else if (index == 1) {
              Navigator.of(context).popUntil(
                (route) => route.settings.name == ManorRoutes.rooms || route.isFirst,
              );
            }
          },
        ),
        Container(
          color: ManorColors.white,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 34),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Room Photo + Price Pill
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: AspectRatio(
                  aspectRatio: 16 / 11,
                  child: ManorNetworkImage(
                    url: room.imageUrl,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 9),
                decoration: BoxDecoration(
                  color: ManorColors.primary,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Text(
                  '\$${room.pricePerNight} / Night',
                  style: ManorTypography.button(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 26),

              // Room Amenities
              Text(
                'Room Amenities',
                style: ManorTypography.heading(fontSize: 28),
              ),
              const SizedBox(height: 14),
              if (room.amenities.isEmpty)
                Text(
                  'No amenities listed.',
                  style: ManorTypography.body(color: ManorColors.mutedText),
                )
              else
                Column(
                  children: [
                    for (final amenity in room.amenities)
                      Container(
                        width: double.infinity,
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: ManorColors.formBoxBg,
                          borderRadius: BorderRadius.circular(10),
                          border: const Border(
                            left: BorderSide(
                              color: ManorColors.primary,
                              width: 4,
                            ),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              _amenityIcon(amenity),
                              color: ManorColors.primary,
                              size: 22,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              amenity,
                              style: ManorTypography.body(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                color: ManorColors.cardText,
                                height: 1.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              const SizedBox(height: 22),

              // Description
              Text(
                'Description',
                style: ManorTypography.heading(fontSize: 28),
              ),
              const SizedBox(height: 10),
              Text(
                room.summary,
                style: ManorTypography.body(fontSize: 15.5, height: 1.75),
              ),
              const SizedBox(height: 14),
              for (final section in room.descriptionSections)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 7),
                        child: Icon(
                          Icons.circle,
                          size: 6,
                          color: ManorColors.primary,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          section,
                          style: ManorTypography.body(fontSize: 14.5, height: 1.65),
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 28),

              // Book This Room Form Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: ManorColors.formBoxBg,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: ManorShadows.bookingForm,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Book This Room',
                        style: ManorTypography.heading(
                          fontSize: 28,
                          color: ManorColors.headingDark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        room.name,
                        style: ManorTypography.body(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: ManorColors.primary,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 18),
                      _FieldLabel('Name *'),
                      TextFormField(
                        controller: _nameController,
                        decoration: const InputDecoration(hintText: 'Your full name'),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Name is required'
                            : null,
                      ),
                      const SizedBox(height: 14),
                      _FieldLabel('Email *'),
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(hintText: 'you@example.com'),
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Email is required';
                          }
                          if (!v.contains('@')) return 'Enter a valid email';
                          return null;
                        },
                      ),
                      const SizedBox(height: 14),
                      _FieldLabel('Phone *'),
                      TextFormField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(hintText: '+1 (506) 555-0199'),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Phone number is required'
                            : null,
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _FieldLabel('Check-in *'),
                                _DateSelectorField(
                                  text: _checkIn != null
                                      ? _dateFormat.format(_checkIn!)
                                      : 'Select date',
                                  onTap: () => _pickDate(isCheckIn: true),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _FieldLabel('Check-out *'),
                                _DateSelectorField(
                                  text: _checkOut != null
                                      ? _dateFormat.format(_checkOut!)
                                      : 'Select date',
                                  onTap: () => _pickDate(isCheckIn: false),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _FieldLabel('Adults'),
                                DropdownButtonFormField<int>(
                                  initialValue: _adults,
                                  items: List.generate(
                                    6,
                                    (i) => DropdownMenuItem(
                                      value: i + 1,
                                      child: Text('${i + 1}'),
                                    ),
                                  ),
                                  onChanged: (v) =>
                                      setState(() => _adults = v ?? 2),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _FieldLabel('Children'),
                                DropdownButtonFormField<int>(
                                  initialValue: _children,
                                  items: List.generate(
                                    5,
                                    (i) => DropdownMenuItem(
                                      value: i,
                                      child: Text('$i'),
                                    ),
                                  ),
                                  onChanged: (v) =>
                                      setState(() => _children = v ?? 0),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      ManorButton(
                        label: _isSubmitting ? 'Sending...' : 'Send Inquiry',
                        fullWidth: true,
                        borderRadius: 8,
                        onPressed: _isSubmitting ? null : _submitInquiry,
                      ),
                      const SizedBox(height: 18),
                      const Divider(color: ManorColors.borderAlt),
                      const SizedBox(height: 12),
                      Center(
                        child: Column(
                          children: [
                            Text(
                              'Book by Phone',
                              style: ManorTypography.body(
                                fontSize: 13,
                                color: ManorColors.mutedText,
                                height: 1.2,
                              ),
                            ),
                            const SizedBox(height: 4),
                            GestureDetector(
                              onTap: () =>
                                  launchManorUrl(ManorRepository.phoneDial),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.phone_outlined,
                                    size: 16,
                                    color: ManorColors.primary,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    ManorRepository.bookByPhoneDisplay,
                                    style: ManorTypography.heading(
                                      fontSize: 22,
                                      color: ManorColors.headingDark,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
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

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: ManorTypography.body(
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
          color: ManorColors.cardText,
          height: 1.2,
        ),
      ),
    );
  }
}

class _DateSelectorField extends StatelessWidget {
  const _DateSelectorField({
    required this.text,
    required this.onTap,
  });

  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(5),
      child: InputDecorator(
        decoration: const InputDecoration(
          suffixIcon: Icon(
            Icons.calendar_today_outlined,
            size: 16,
            color: ManorColors.primary,
          ),
        ),
        child: Text(
          text,
          style: ManorTypography.body(
            fontSize: 13.5,
            color: text == 'Select date'
                ? ManorColors.mutedText
                : ManorColors.cardText,
            height: 1.2,
          ),
        ),
      ),
    );
  }
}
