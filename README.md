# Blog App

A modern, feature-rich blog application built with Flutter that provides an intuitive interface for discovering articles, exploring author profiles, and reading engaging content with advanced search capabilities, responsive design, and comprehensive author information.

![Blog App](assets/images/home.png)
_Main interface showcasing articles and featured content_

## Features

### 📰 Core Blog Management

- **Article Discovery**: Browse extensive collection of blog posts with beautiful card layouts
- **Author Profiles**: Detailed author information with contact details and published articles
- **Post Details**: Complete article view with comments and user interactions
- **Comment System**: Interactive commenting with author information and threaded discussions
- **Responsive Navigation**: Adaptive navigation between articles, authors, and post details

### 📱 User Interface & Experience

- **Material Design 3**: Modern interface following latest Material Design guidelines with Exo font
- **Dark Mode Support**: Complete dark mode implementation with theme-aware colors
- **Responsive Design**: Optimized layouts for mobile, tablet, and desktop screens
- **Interactive Cards**: Rich content cards with hover effects and intuitive navigation
- **Smart Navigation**: Bottom navigation with responsive breakpoints and route management

### 🔍 Advanced Features

- **Real-time Data**: Fetch articles, authors, and comments from JSONPlaceholder API
- **Error Handling**: Comprehensive error states with user-friendly messages
- **Loading States**: Elegant loading indicators and skeleton screens
- **Safe Parsing**: Robust JSON parsing with error recovery and validation
- **Comment Integration**: Full comment system with author details and content display

### 💾 Data Management

- **API Integration**: RESTful API integration with JSONPlaceholder service
- **State Management**: Riverpod for efficient state management and caching
- **Error Recovery**: Graceful error handling with fallback mechanisms
- **Type Safety**: Strong typing with comprehensive model definitions

## Screenshots

|           Home Screen           |               Post Details               |               Author Profile               |
| :-----------------------------: | :--------------------------------------: | :----------------------------------------: |
| ![Home](assets/images/home.png) | ![Detail](assets/images/post_detail.png) | ![Author](assets/images/author_detail.png) |

|             Authors List              |             Comments View              |              Light Mode               |
| :-----------------------------------: | :------------------------------------: | :-----------------------------------: |
| ![Authors](assets/images/authors.png) | ![Comments](assets/images/comment.png) | ![Dark](assets/images/light_mode.png) |

## Technical Architecture

### 📁 Project Structure

```
lib/
├── main.dart                          # App entry point with theme configuration
├── models/
│   ├── author.dart                    # Author data model with company info
│   ├── comments.dart                  # Comment model with email and content
│   └── post.dart                      # Blog post model with user relations
├── providers/
│   ├── author_providers.dart          # Author state management with Riverpod
│   ├── comment_provider.dart          # Comment fetching and state management
│   └── post_providers.dart            # Post data providers and caching
├── screens/
│   ├── author_details_screen.dart     # Detailed author profile with posts
│   ├── authors_screen.dart            # Author listing and grid view
│   ├── home_screen.dart               # Main dashboard with featured posts
│   └── post_details_screen.dart       # Article view with comments
├── utils/
│   ├── api_response.dart              # API response wrapper with error handling
│   ├── json_placeholder_service.dart  # HTTP service for JSONPlaceholder API
│   ├── responsive_breakpoints.dart    # Screen size utilities and breakpoints
│   └── safe_parser.dart               # Safe JSON parsing with error recovery
├── widgets/
│   ├── article_grid_view.dart         # Article grid layout component
│   ├── author_card.dart               # Author profile card component
│   ├── comment_card.dart              # Comment display component
│   ├── post_card.dart                 # Blog post card with author info
│   ├── post_grid_view.dart            # Post grid layout component
│   └── common/
│       └── responsive_navigation.dart # Adaptive navigation component
```

### 🏗️ Key Components

- **Riverpod State Management**: Efficient state management with caching and error handling
- **JSONPlaceholder Integration**: Real-time data fetching from external API
- **Safe Parsing System**: Robust JSON parsing with comprehensive error recovery
- **Responsive Components**: Adaptive UI components for different screen sizes
- **Theme System**: Complete Material Design 3 implementation with dark mode

### 🎨 Design System

```dart
// Color Palette
class AppColors {
  static const primary = Color(0xFF6366F1);     // Purple/indigo primary
  static const primaryVariant = Color(0xFF4F46E5); // Darker variant
  static const secondary = Color(0xFF8B5CF6);   // Lighter purple accent
  static const background = Color(0xFFFAFAFA);  // Light background
  static const surface = Colors.white;          // Card surfaces
}

// Typography with Google Fonts (Exo)
ThemeData lightTheme = ThemeData(
  textTheme: GoogleFonts.exoTextTheme(
    ThemeData.light().textTheme,
  ),
  appBarTheme: AppBarTheme(
    titleTextStyle: GoogleFonts.exo(
      fontSize: 20,
      fontWeight: FontWeight.w600,
    ),
  ),
);
```

### 🔧 State Management with Riverpod

```dart
// Author Provider Example
final authorProvider = AsyncNotifierProvider.family<AuthorAsyncNotifier, Author, int>(() {
  return AuthorAsyncNotifier();
});

// Posts Provider
final postsProvider = AsyncNotifierProvider<PostsAsyncNotifier, List<Post>>(() {
  return PostsAsyncNotifier();
});

// Comments Provider
final commentsProvider = AsyncNotifierProvider.family<CommentsAsyncNotifier, List<Comment>, int>(() {
  return CommentsAsyncNotifier();
});
```

### 🌐 API Integration

```dart
// JSONPlaceholder Service
class JSONPlaceholderService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  static Future<ApiResponse<List<Post>>> getPosts() async {
    // Implementation with error handling
  }

  static Future<ApiResponse<Author>> getAuthor(int userId) async {
    // Implementation with safe parsing
  }

  static Future<ApiResponse<List<Comment>>> getComments(int postId) async {
    // Implementation with comment fetching
  }
}
```

## Getting Started

### Prerequisites

- Flutter SDK (>=3.7.2)
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- iOS Simulator / Android Emulator or physical device
- Internet connection for API data

### Installation

1. **Clone the repository**

   ```bash
   git clone https://github.com/yourusername/blog_app.git
   cd blog_app
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Building for Production

#### Android APK

```bash
flutter build apk --release
```

#### iOS (requires macOS and Xcode)

```bash
flutter build ios --release
```

#### Web

```bash
flutter build web
```

## Platform Support

| Platform   | Status       | Notes                        |
| ---------- | ------------ | ---------------------------- |
| 📱 iOS     | ✅ Supported | Optimized for iPhone/iPad    |
| 🤖 Android | ✅ Supported | Material Design 3 components |
| 🌐 Web     | ✅ Supported | Progressive Web App ready    |
| 💻 macOS   | ✅ Supported | Native desktop experience    |
| 🪟 Windows | ✅ Supported | Native Windows application   |
| 🐧 Linux   | ✅ Supported | GTK-based application        |

## App Features in Detail

### Blog Post Management

- **Complete Post Information**: Title, body content, author details, and user interactions
- **Author Integration**: Full author profiles with contact information and company details
- **Comment System**: Threaded comments with author attribution and email display
- **Real-time Loading**: Dynamic content loading with proper error states

### Author Profiles

```dart
// Author detail screen with posts
class AuthorDetailsScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authorAsyncValue = ref.watch(authorProvider(authorId));
    final postsAsyncValue = ref.watch(postsProvider);

    return authorAsyncValue.when(
      data: (author) => _buildAuthorDetails(context, author, postsAsyncValue),
      error: (error, stackTrace) => _buildErrorState(context, error),
      loading: () => _buildLoadingState(context),
    );
  }
}
```

### Responsive Design

- **Mobile-first approach** with tablet and desktop optimizations
- **Adaptive navigation** that switches between bottom navigation and drawer
- **Flexible grid systems** for optimal content display across devices
- **Touch-friendly interfaces** with appropriate spacing and Material Design 3 guidelines

### Comment System

```dart
// Comment display with theme-aware styling
class CommentCard extends StatelessWidget {
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark
            ? theme.colorScheme.surface.withOpacity(0.8)
            : theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(
          color: theme.colorScheme.outline.withOpacity(0.3),
        ),
      ),
      child: // Comment content
    );
  }
}
```

## Dependencies

| Package            | Version | Purpose                   |
| ------------------ | ------- | ------------------------- |
| `flutter`          | SDK     | Core Flutter framework    |
| `flutter_riverpod` | ^2.6.1  | State management solution |
| `http`             | ^1.5.0  | HTTP client for API calls |
| `google_fonts`     | ^6.2.1  | Exo font and typography   |
| `cupertino_icons`  | ^1.0.8  | iOS-style icons           |
| `flutter_lints`    | ^5.0.0  | Code quality and linting  |

## Development

### Code Style

This project follows [Dart style guidelines](https://dart.dev/guides/language/effective-dart/style) and uses `flutter_lints` for consistent code quality.

### API Integration

The app integrates with JSONPlaceholder API for:

- **Posts**: `/posts` - Blog articles with title, body, and user ID
- **Users**: `/users/{id}` - Author information with contact details
- **Comments**: `/posts/{id}/comments` - Post comments with author info

### Error Handling

```dart
// Safe JSON parsing with error recovery
class SafeJSONParser {
  static ParseResult<List<Post>> parsePosts(dynamic jsonData) {
    return switch (jsonData) {
      List<dynamic> list => () {
        final List<Post> posts = [];
        final List<String> errors = [];

        for (int i = 0; i < list.length; i++) {
          try {
            final post = Post.fromJson(list[i] as Map<String, dynamic>);
            posts.add(post);
          } catch (e) {
            errors.add('Failed to parse post at index $i: $e');
          }
        }

        return errors.length > list.length / 2
            ? ParseError<List<Post>>(/* error handling */)
            : ParseSuccess(posts, warnings: /* warnings */);
      }(),
      _ => ParseError<List<Post>>(/* type error */)
    };
  }
}
```

### Testing

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage
```

## Performance Optimizations

- **Riverpod Caching**: Efficient state management with automatic caching
- **Lazy Loading**: ListView builders for efficient memory usage
- **Image Optimization**: Network image loading with proper error handling
- **API Response Caching**: Reduced network calls through Riverpod providers
- **Theme-aware Components**: Optimized rendering for light and dark modes

## Material Design 3 Implementation

- **Color System**: Complete Material Design 3 color roles implementation
- **Typography**: Google Fonts (Exo) integration with proper theming
- **Component Library**: Material Design 3 components throughout the app
- **Dark Mode**: Full dark mode support with theme-aware colors
- **Accessibility**: Proper contrast ratios and touch targets

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

---

**Built with ❤️ using Flutter and Material Design 3**

_Last updated: August 17, 2025_
