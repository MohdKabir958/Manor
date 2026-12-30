# Mahogany Manor — Flutter Mobile App (Android & iOS)

A Flutter replica of [https://www.mmanor.ca/](https://www.mmanor.ca/) (Mahogany Manor Bed & Breakfast, Saint John, NB, Canada) built for **Android** and **iOS** with exact brand design tokens, typography, page structure, and interactive features.

## Design Tokens

| Token | Value |
|---|---|
| Primary Brand (`--theme-color`) | `#C77A63` (Terracotta / Dusty Coral) |
| Primary Hover | `#A05A48` |
| Dark Surface (`dark-bg`, Sticky Header, Footer) | `#252638` |
| Dark Card (`icon_box-1.alt`) | `#303142` |
| Footer Bottom Bar | `#202130` |
| Mobile Drawer Surface | `#202020` (with `70%` `#C77A63` scrim) |
| Warm Cream Section Background | `#FAF5F2` |
| Heading Text | `#2B2D42` |
| Body Text | `#6E6E6E` |
| Star Rating Gold | `#FFBF1A` |

**Typography (via `google_fonts`):**
- **Corinthia** — Brand logo wordmark & homepage hero headline
- **Cormorant** — Section headings, room titles, blog titles, footer headings
- **DM Sans** — Body copy, eyebrows, navigation, forms, and buttons

## Pages & Routes

- `/` — Homepage (Hero, About Us, Testimonials carousel, Our Best Amenities, CTA Banner, Latest Blogs, Footer)
- `/about-us` — About Us + guest testimonials
- `/rooms` — Room categories (Standard Room & Deluxe Room)
- `/category` — Rooms in a selected category with circular `#C77A63` price badges
- `/room-detail` — Full room details, amenities, seasonal rates, and **Book This Room** inquiry form (with date pickers, guest dropdowns, validation, and tap-to-call `1.800.796.7755`)
- `/gallery` — 11-photo gallery grid with full-screen swipeable Lightbox viewer
- `/blog` — All 6 blog posts
- `/blog-detail` — Full article view + suggested blogs
- `/allreviews` — All guest reviews + live **Add Reviews** form
- `/contact-us` — **Send Us a Message** form + Contact Information card
- `/privacy-policy` & `/terms-conditions` — Legal placeholder pages matching the live site

## Architecture

```text
lib/
├── main.dart
├── domain/models/manor_models.dart
├── data/repositories/manor_repository.dart
└── ui/
    ├── core/
    │   ├── manor_theme.dart
    │   ├── manor_shell.dart
    │   └── manor_widgets.dart
    └── features/
        ├── home/views/home_view.dart
        ├── about/views/about_view.dart
        ├── rooms/views/{rooms_view,category_rooms_view,room_detail_view}.dart
        ├── gallery/views/gallery_view.dart
        ├── blog/views/{blog_view,blog_detail_view}.dart
        ├── reviews/views/reviews_view.dart
        ├── contact/views/contact_view.dart
        └── legal/views/legal_view.dart
```

## Backend Integration

The live `mmanor.ca` website uses server-rendered PHP forms (with Google reCAPTCHA v2) rather than a public REST/GraphQL API. Form submission hooks live in `lib/data/repositories/manor_repository.dart`:
- `submitBookingInquiry(BookingInquiry)`
- `submitContactMessage(ContactMessage)`
- `submitReview({author, email, content})`

Replace the simulated delay in each method with your client's backend HTTP endpoint when ready.

## Running the App

```bash
flutter pub get
flutter run
```
