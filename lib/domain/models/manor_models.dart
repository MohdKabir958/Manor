/// Domain models for Mahogany Manor Bed & Breakfast.
class ManorAmenity {
  const ManorAmenity({
    required this.title,
    required this.description,
    this.imageUrl,
  });

  final String title;
  final String description;
  final String? imageUrl;
}

class ManorReview {
  const ManorReview({
    required this.id,
    required this.author,
    required this.content,
    this.rating = 5,
  });

  final String id;
  final String author;
  final String content;
  final int rating;
}

class RoomCategory {
  const RoomCategory({
    required this.slug,
    required this.name,
    required this.imageUrl,
    required this.startingPrice,
    required this.description,
  });

  final String slug;
  final String name;
  final String imageUrl;
  final int startingPrice;
  final String description;
}

class ManorRoom {
  const ManorRoom({
    required this.slug,
    required this.categorySlug,
    required this.categoryName,
    required this.name,
    required this.imageUrl,
    required this.pricePerNight,
    required this.offSeasonRate,
    required this.peakSeasonRate,
    required this.amenities,
    required this.summary,
    required this.descriptionSections,
  });

  final String slug;
  final String categorySlug;
  final String categoryName;
  final String name;
  final String imageUrl;
  final int pricePerNight;
  final int offSeasonRate;
  final int peakSeasonRate;
  final List<String> amenities;
  final String summary;
  final List<String> descriptionSections;
}

class ManorBlogPost {
  const ManorBlogPost({
    required this.slug,
    required this.title,
    required this.imageUrl,
    required this.dateLabel,
    required this.excerpt,
    required this.paragraphs,
  });

  final String slug;
  final String title;
  final String imageUrl;
  final String dateLabel;
  final String excerpt;
  final List<String> paragraphs;
}

class GalleryPhoto {
  const GalleryPhoto({
    required this.url,
    required this.caption,
  });

  final String url;
  final String caption;
}

class BookingInquiry {
  const BookingInquiry({
    required this.roomName,
    required this.name,
    required this.email,
    required this.phone,
    required this.checkIn,
    required this.checkOut,
    required this.adults,
    required this.children,
  });

  final String roomName;
  final String name;
  final String email;
  final String phone;
  final DateTime checkIn;
  final DateTime checkOut;
  final int adults;
  final int children;
}

class ContactMessage {
  const ContactMessage({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.message,
  });

  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String message;
}
