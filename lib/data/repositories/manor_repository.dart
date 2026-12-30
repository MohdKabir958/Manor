import '../../domain/models/manor_models.dart';

/// Repository supplying Mahogany Manor data and form submission hooks.
///
/// Replace the simulated delays in [submitBookingInquiry], [submitContactMessage],
/// and [submitReview] with HTTP calls to the client's live backend endpoints
/// when ready for production integration.
class ManorRepository {
  ManorRepository._();

  static final ManorRepository instance = ManorRepository._();

  // Brand & Contact Info
  static const String brandName = 'Mahogany Manor';
  static const String baseUrl = 'https://www.mmanor.ca';
  static const String address = '220 Germain Street, Saint John, NB – Canada E2L 2G4';
  static const String email = 'mmanorbb@nbnet.nb.ca';
  static const String phoneDisplay = '+1 800-796-7755';
  static const String phoneDial = 'tel:+18007967755';
  static const String bookByPhoneDisplay = '1.800.796.7755';
  static const String facebookUrl =
      'https://www.facebook.com/people/Mahogany-Manor/100057444010409/';
  static const String twitterUrl = 'https://x.com/';
  static const String linkedInUrl = 'https://www.linkedin.com/';
  static const String creditUrl = 'https://www.apexwebsoft.com/';
  static const String wikipediaPhotoUrl =
      'https://en.wikipedia.org/wiki/File:Saint_John,_NB,_historical_home_and_B%26B,_Germain_St..jpg';

  // Core Image URLs
  static const String heroImageUrl =
      '$baseUrl/admin/dashboard/uploads/home/slider/6a196d11ed4d22.10781365.jpg';
  static const String aboutLaptopImageUrl =
      '$baseUrl/admin/dashboard/uploads/about1741130347_laptop.png';
  static const String ctaBannerImageUrl =
      '$baseUrl/assets/images/resource/room-4.jpg';

  // About copy
  static const String heroTitle =
      'Distinctively Different in the Heart of “Uptown” Saint Johns';
  static const String heroSubtitle =
      'Experience the charm of a restored 1905 home with warm hospitality, homemade breakfast, and comfortable rooms.';
  static const String aboutSummary =
      'Set in a restored 1905 home on a quiet residential street in Uptown Saint John, '
      'Mahogany Manor offers a garden area, a large cedar deck with a swing, and uniquely '
      'decorated rooms featuring antique furniture and private baths.';
  static const String aboutExtended =
      'Just an 11-minute walk from the beach and a 9-minute walk from both the Old City Market '
      'and the Imperial Theatre, the manor pairs historic character with everyday comfort. '
      'Each guest room includes a keepsake journal where travelers share stories, and each morning '
      'begins with a homemade breakfast featuring seasonal fruit, house-made jams, and hot main courses '
      'prepared to accommodate special dietary needs. A shared guest family room provides cable TV, '
      'and the Canada Games Aquatic Centre is less than 1 km away.';

  // Home Amenities
  static const List<ManorAmenity> featuredAmenities = [
    ManorAmenity(
      title: 'I Want Something Different!',
      description:
          'Discover distinctive architecture, local dining, museums, galleries, and theatre — '
          'all within easy walking distance of Mahogany Manor in Uptown Saint John.',
      imageUrl: '$baseUrl/admin/dashboard/uploads/our_amenities/adventure_icon_1.png',
    ),
    ManorAmenity(
      title: 'Massage Therapy',
      description:
          'Unwind after a long drive or flight at our in-house massage centre. '
          'On-site massage therapist and owner Carl offers flexible hours tailored to help you relax.',
      imageUrl: '$baseUrl/admin/dashboard/uploads/our_amenities/adventure_icon_2.png',
    ),
  ];

  // Room Categories
  static const List<RoomCategory> categories = [
    RoomCategory(
      slug: 'standard-room',
      name: 'Standard Room',
      imageUrl: '$baseUrl/admin/dashboard/uploads/category/67b5b47a0234a6.61250716.jpg',
      startingPrice: 130,
      description:
          'Classic heritage comfort with antique accents, private bath with shower, and morning breakfast.',
    ),
    RoomCategory(
      slug: 'deluxe-room',
      name: 'Deluxe Room',
      imageUrl: '$baseUrl/admin/dashboard/uploads/category/67b6dd752337f9.55723328.jpg',
      startingPrice: 140,
      description:
          'Spacious signature suites featuring refined historic décor, quiet ambiance, and thoughtful amenities.',
    ),
  ];

  // Rooms
  static const List<ManorRoom> rooms = [
    ManorRoom(
      slug: 'silhouette',
      categorySlug: 'standard-room',
      categoryName: 'Standard Room',
      name: 'Silhouette',
      imageUrl: '$baseUrl/admin/dashboard/uploads/standard%20room%201.jpg',
      pricePerNight: 130,
      offSeasonRate: 130,
      peakSeasonRate: 140,
      amenities: ['Free WiFi', 'TV', 'Deck and Gardens', 'Laundry'],
      summary:
          'A serene standard guest room thoughtfully styled with period furnishings, '
          'a private bath with shower, and access to the manor’s gardens and cedar deck.',
      descriptionSections: [
        'Rates: \$130 / night Off-Season (Nov 1 – Apr 30) • \$140 / night Peak-Season (May 1 – Oct 31).',
        'Taxes: Subject to 3.5% municipal tourism tax and 15% HST. Corporate and hospital rates available on request.',
        'Shared Manor Perks: Homemade breakfast daily, complimentary Wi-Fi, off-street parking, guest lounge, laundry access, and cedar deck with gardens.',
        'House Policy: 100% smoke-free property. Pet-friendly arrangements available upon prior inquiry.',
      ],
    ),
    ManorRoom(
      slug: 'garden-chamber',
      categorySlug: 'standard-room',
      categoryName: 'Standard Room',
      name: 'Garden Chamber',
      imageUrl: '$baseUrl/admin/dashboard/uploads/rooms/67b72d45a42fc0.89266956.jpg',
      pricePerNight: 130,
      offSeasonRate: 130,
      peakSeasonRate: 140,
      amenities: ['Free WiFi', 'TV', 'Deck and Gardens', 'Laundry'],
      summary:
          'Overlooking the quiet residential grounds, the Garden Chamber blends 1905 architectural charm '
          'with restful bedding, a guest journal, and private en-suite shower.',
      descriptionSections: [
        'Rates: \$130 / night Off-Season (Nov 1 – Apr 30) • \$140 / night Peak-Season (May 1 – Oct 31).',
        'Taxes: Subject to 3.5% municipal tourism tax and 15% HST. Corporate and hospital rates available on request.',
        'Shared Manor Perks: Homemade breakfast daily, complimentary Wi-Fi, off-street parking, guest lounge, laundry access, and cedar deck with gardens.',
        'House Policy: 100% smoke-free property. Pet-friendly arrangements available upon prior inquiry.',
      ],
    ),
    ManorRoom(
      slug: 'mahogany-rest',
      categorySlug: 'deluxe-room',
      categoryName: 'Deluxe Room',
      name: 'Mahogany Rest',
      imageUrl: '$baseUrl/admin/dashboard/uploads/rooms/67b6e9d933be42.40852065.jpg',
      pricePerNight: 140,
      offSeasonRate: 130,
      peakSeasonRate: 140,
      amenities: [],
      summary:
          'Rich wood tones and warm vintage details define Mahogany Rest — an inviting deluxe retreat '
          'designed for unhurried mornings and restful evenings in Uptown Saint John.',
      descriptionSections: [
        'Rates: \$130 / night Off-Season (Nov 1 – Apr 30) • \$140 / night Peak-Season (May 1 – Oct 31).',
        'Taxes: Subject to 3.5% municipal tourism tax and 15% HST. Corporate and hospital rates available on request.',
        'Shared Manor Perks: Homemade breakfast daily, complimentary Wi-Fi, off-street parking, guest lounge, laundry access, and cedar deck with gardens.',
        'House Policy: 100% smoke-free property. Pet-friendly arrangements available upon prior inquiry.',
      ],
    ),
    ManorRoom(
      slug: 'cranberry-wine',
      categorySlug: 'deluxe-room',
      categoryName: 'Deluxe Room',
      name: 'Cranberry Wine',
      imageUrl: '$baseUrl/admin/dashboard/uploads/rooms/67b6ea940bf0d8.13295671.jpg',
      pricePerNight: 140,
      offSeasonRate: 130,
      peakSeasonRate: 140,
      amenities: [],
      summary:
          'Deep seasonal hues and classic antique styling make Cranberry Wine a cozy deluxe escape '
          'steps from Saint John’s historic landmarks, dining, and waterfront.',
      descriptionSections: [
        'Rates: \$130 / night Off-Season (Nov 1 – Apr 30) • \$140 / night Peak-Season (May 1 – Oct 31).',
        'Taxes: Subject to 3.5% municipal tourism tax and 15% HST. Corporate and hospital rates available on request.',
        'Shared Manor Perks: Homemade breakfast daily, complimentary Wi-Fi, off-street parking, guest lounge, laundry access, and cedar deck with gardens.',
        'House Policy: 100% smoke-free property. Pet-friendly arrangements available upon prior inquiry.',
      ],
    ),
  ];

  // Guest Reviews (in-memory list so submitting a review adds it live)
  final List<ManorReview> _reviews = [
    const ManorReview(
      id: 'rev-1',
      author: 'Arnaud',
      content:
          'Warm, attentive hosts who made us feel right at home with thoughtful local tips '
          'and a delicious morning breakfast in a peaceful setting.',
    ),
    const ManorReview(
      id: 'rev-2',
      author: 'Madelaine',
      content:
          'A wonderful stay from start to finish — charming atmosphere, impeccable details, '
          'and genuinely welcoming hospitality we look forward to revisiting.',
    ),
    const ManorReview(
      id: 'rev-3',
      author: 'Pj',
      content:
          'Ideal location in a historic home in central Saint John. Carl and Jim were gracious hosts, '
          'and even arranged an early breakfast before our ferry departure.',
    ),
  ];

  List<ManorReview> get reviews => List.unmodifiable(_reviews);

  List<ManorRoom> roomsByCategory(String categorySlug) {
    return rooms.where((room) => room.categorySlug == categorySlug).toList();
  }

  // Gallery Photos (all 11 from mmanor.ca/gallery)
  static const List<GalleryPhoto> galleryPhotos = [
    GalleryPhoto(
      url: '$baseUrl/admin/dashboard/uploads/gallery/67b2efa5dee1d0.75318641.jpg',
      caption: 'Mahogany Manor Exterior & Grounds',
    ),
    GalleryPhoto(
      url: '$baseUrl/admin/dashboard/uploads/gallery/67b2f0cd93c440.42869449.jpg',
      caption: 'Historic Parlor & Sitting Area',
    ),
    GalleryPhoto(
      url: '$baseUrl/admin/dashboard/uploads/gallery/67b2f0d6b09191.63030334.jpg',
      caption: 'Restored 1905 Interior Details',
    ),
    GalleryPhoto(
      url: '$baseUrl/admin/dashboard/uploads/gallery/67b2f0e5bc3e75.24741435.jpg',
      caption: 'Guest Room & Antique Accents',
    ),
    GalleryPhoto(
      url: '$baseUrl/admin/dashboard/uploads/gallery/67b2f0ec88b668.34056623.jpg',
      caption: 'Cozy Suite Corner',
    ),
    GalleryPhoto(
      url: '$baseUrl/admin/dashboard/uploads/gallery/67b2f16958ae47.16812828.jpg',
      caption: 'Morning Dining Room',
    ),
    GalleryPhoto(
      url: '$baseUrl/admin/dashboard/uploads/gallery/67b2f17371cf26.94524887.jpg',
      caption: 'Cedar Deck & Garden Swing',
    ),
    GalleryPhoto(
      url: '$baseUrl/admin/dashboard/uploads/gallery/67b2f1820451e2.90348628.jpg',
      caption: 'Stained Glass & Woodwork',
    ),
    GalleryPhoto(
      url: '$baseUrl/admin/dashboard/uploads/gallery/67b2f18a1fb711.01310232.jpg',
      caption: 'Heritage Staircase',
    ),
    GalleryPhoto(
      url: '$baseUrl/admin/dashboard/uploads/gallery/67b2f190c3a067.23698083.jpg',
      caption: 'Comfortable Bed & Breakfast Suite',
    ),
    GalleryPhoto(
      url: '$baseUrl/admin/dashboard/uploads/gallery/67b2f1975340d5.43228593.jpg',
      caption: 'Garden Retreat at the Manor',
    ),
  ];

  // Blog Posts (all 6 routes from mmanor.ca/blog)
  static const List<ManorBlogPost> blogPosts = [
    ManorBlogPost(
      slug: 'best-places-to-stay-in-new-brunswick-canada',
      title: 'Best Time and Places to Stay in New Brunswick, Canada',
      imageUrl:
          '$baseUrl/admin/dashboard/uploads/blog/Best_Places_to_Stay_in_New_Brunswick,_Canada.png',
      dateLabel: 'Travel Guide',
      excerpt:
          'Plan your Atlantic Canada getaway with tips on seasons, coastal towns, and charming B&B stays.',
      paragraphs: [
        'New Brunswick blends dramatic Bay of Fundy coastlines, vibrant heritage neighborhoods, and welcoming small-town hospitality throughout the year.',
        'Staying in Uptown Saint John places you within walking distance of the Old City Market, Imperial Theatre, local galleries, and waterfront trails — making a historic bed and breakfast an ideal home base.',
        'Summer brings festivals and warm harbor breezes, while autumn offers crisp air and vivid foliage across nearby parks and scenic drives.',
      ],
    ),
    ManorBlogPost(
      slug: 'best-time-to-visit-and-affordable-stay-in-new-brunswick-canada',
      title: 'Best Time to Visit and Affordable Stay in New Brunswick, Canada',
      imageUrl:
          '$baseUrl/admin/dashboard/uploads/blog/Best_Time_to_Visit_and_Affordable_Stay_in_New_Brunswick,_Canada.jpg',
      dateLabel: 'Planning',
      excerpt:
          'Compare peak and off-season rates to enjoy the best value during your visit to Saint John.',
      paragraphs: [
        'Travelers looking for value can take advantage of off-season rates from November 1 through April 30, when the city is peaceful and local cafes invite unhurried afternoons.',
        'Peak season from May 1 through October 31 showcases Saint John at its liveliest, with harbor excursions, farmers markets, and outdoor dining.',
        'Booking directly by phone or inquiry form ensures personalized room recommendations, dietary notes for breakfast, and up-to-date corporate or hospital rates.',
      ],
    ),
    ManorBlogPost(
      slug: 'Things-to-Do-in-Saint-John-This-Summer-Vacation-Activities',
      title: 'Things to Do in Saint John This Summer Vacation Activities',
      imageUrl:
          '$baseUrl/admin/dashboard/uploads/blog/Things_to_Do_in_Saint_John_This_Summer_Vacation_Activities.jpg',
      dateLabel: 'Activities',
      excerpt:
          'Explore historic walking tours, waterfront markets, beaches, and family-friendly attractions near Germain Street.',
      paragraphs: [
        'Begin your morning with a stroll to the historic Old City Market for fresh local produce, baked goods, and handmade crafts.',
        'Take in a show at the Imperial Theatre, explore nearby museums and art galleries, or head down to the waterfront to experience the Bay of Fundy tides.',
        'After a full day outdoors, return to the quiet cedar deck and garden swing at Mahogany Manor.',
      ],
    ),
    ManorBlogPost(
      slug:
          'How-Every-Season-Feels-Special-When-You-Stay-at-a-Saint-John-Bed-and-Breakfast',
      title:
          'How Every Season Feels Special When You Stay at a Saint John Bed and Breakfast',
      imageUrl:
          '$baseUrl/admin/dashboard/uploads/blog/How_Every_Season_Feels_Special_When_You_Stay_at_a_Saint_John_Bed_and_Breakfast.png',
      dateLabel: 'Seasons',
      excerpt:
          'From blooming spring gardens to cozy winter mornings, experience four-season charm in a 1905 home.',
      paragraphs: [
        'Every season brings its own rhythm to Uptown Saint John. Spring awakens the gardens around the manor with fresh blooms and crisp coastal mornings.',
        'Summer invites evenings on the cedar deck, autumn paints the surrounding streets in warm gold, and winter turns the parlor into a cozy retreat over homemade breakfast and hot coffee.',
      ],
    ),
    ManorBlogPost(
      slug: 'top-bnbs-in-new-brunswick-canada-for-your-next-getaway',
      title: 'Top B&Bs in New Brunswick, Canada for Your Next Getaway',
      imageUrl:
          '$baseUrl/admin/dashboard/uploads/blog/Top_BBs_in_New_Brunswick,_Canada_for_Your_Next_Getaway.jpg',
      dateLabel: 'Stays',
      excerpt:
          'What sets a classic restored heritage bed and breakfast apart from standard hotel stays.',
      paragraphs: [
        'Unlike cookie-cutter hotels, a heritage bed and breakfast offers character, history, and personal connection. Each room tells its own story through antique furnishings and guest journals.',
        'Pair thoughtful host guidance with homemade breakfasts tailored to your dietary preferences for a truly memorable Atlantic Canada trip.',
      ],
    ),
    ManorBlogPost(
      slug: 'youth-adventure-programs-to-try-this-summer-in-saint-john',
      title: 'Youth Adventure Programs to Try This Summer in Saint John',
      imageUrl:
          '$baseUrl/admin/dashboard/uploads/blog/Youth_Adventure_Programs_to_Try_This_Summer_in_Saint_John.jpg',
      dateLabel: 'Community',
      excerpt:
          'Family-friendly recreation, aquatics, and outdoor discoveries within minutes of Uptown.',
      paragraphs: [
        'Families visiting Saint John will find engaging activities close by, including the Canada Games Aquatic Centre less than 1 km from Mahogany Manor.',
        'Coastal trails, park playgrounds, and interactive museum exhibits make Saint John a rewarding destination for travelers of all ages.',
      ],
    ),
  ];

  Future<void> submitBookingInquiry(BookingInquiry inquiry) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
  }

  Future<void> submitContactMessage(ContactMessage message) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
  }

  Future<void> submitReview({
    required String author,
    required String email,
    required String content,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    _reviews.insert(
      0,
      ManorReview(
        id: 'rev-${DateTime.now().millisecondsSinceEpoch}',
        author: author.trim(),
        content: content.trim(),
      ),
    );
  }
}
