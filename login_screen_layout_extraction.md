# NexFaculty Login Screen Layout Extraction & Blueprint

This document details the layout structure, custom widgets, styling, and asset dependencies of the **Login Screen** from the current project. Use this blueprint to clone the identical layout, animations, and responsive behaviors in another project.

---

## 1. Architectural Overview & Responsive Grid

The login screen employs a fully responsive screen design using the `flutter_screenutil` package (base design size: `1440` x `1024` on desktop and `390` x `844` on mobile).

### Desktop Layout (Width $\ge 1024$ px)
- **Left Column (65% width):** Hero content wrapper (`ResponsiveBackgroundWrapper`) containing a title with gold accents, a custom divider, a subtitle, three horizontal feature widgets (`FeatureItem`), and a summary stats bar (`_StatsBar`).
- **Right Column (35% width):** Form area container containing the authentication card (`NexScholarsLoginFormWidget`).

### Mobile/Tablet Layout (Width $< 1024$ px)
- **Full Screen Background:** The entire viewport is covered by the `ResponsiveBackgroundWrapper`.
- **Top Header:** Row containing the `AppLogo` and a hamburger menu button.
- **Body:** Hero content (`_LoginHeroContent`) is displayed in the main viewport.
- **Drawer Slide-in:** Tapping the menu button slides in a full-height drawer containing the login/signup form card (`NexScholarsLoginFormWidget`) from the right side of the screen using a slide-and-fade transition.

---

## 2. Core Layout Tree

```mermaid
graph TD
    A[Scaffold] --> B[AuthView]
    B --> C[_AuthResponsiveLayout]
    C -->|Desktop >= 1024px| D[Row]
    D --> E[Expanded flex:65 - ResponsiveBackgroundWrapper]
    E --> F[_LoginHeroContent]
    F --> F1[Empowering next generation Title]
    F --> F2[Slogan & Divider]
    F --> F3[FeatureItem Row: Quality Education, Expert Mentors, Trusted Platform]
    F --> F4[_StatsBar: Learners, Mentors, Satisfaction]
    D --> G[Expanded flex:35 - Form Container]
    G --> H[NexScholarsLoginFormWidget]
    
    C -->|Mobile/Tablet < 1024px| I[ResponsiveBackgroundWrapper]
    I --> J[SafeArea Column]
    J --> K[Row: AppLogo + Hamburger IconButton]
    J --> L[Expanded: _LoginHeroContent]
    K -->|OnPressed| M[General Dialog Slide-in]
    M --> N[_MobileDrawerBody]
    N --> H
```

---

## 3. Style Guide & Colors (AppColors)

The following color palette is extracted from `lib/nexfaculty/theme/app_colors.dart` and must be present in the target project:

| Color Variable | Value | Description |
| :--- | :--- | :--- |
| `AppColors.navyDark` | `0xFF071330` | Login Header Text color |
| `AppColors.blue` | `0xFF142B6F` | Login button start gradient |
| `AppColors.blueHover` | `0xFF2344A3` | Login button end gradient & hover shadow |
| `AppColors.blueAccent` | `0xFF4B7BFF` | Stats bar divider color |
| `AppColors.gold` | `0xFFF4B942` | Hero text highlight & lines |
| `AppColors.goldSoft` | `0xFFFFF4DD` | Icon backgrounds |
| `AppColors.amber` | `0xFFFFC107` | Textfield focus border & checkbox |
| `AppColors.amberDark` | `0xFFFFB300` | Register button hover text |
| `AppColors.textPrimary` | `0xFF111827` | Headings and primary text |
| `AppColors.textSecondary` | `0xFF5E6472` | Subtitle/desc text |
| `AppColors.gray50` | `0xFFF9FAFB` | Textfield fill color |
| `AppColors.gray300` | `0xFFD1D5DB` | Textfield default border |
| `AppColors.panelBorder` | `0xFFEAEAEA` | Card outlines |
| `AppColors.white` | `0xFFFFFFFF` | Cards & social buttons background |

---

## 4. Key Components Implementation Specs

### A. Responsive Background Wrapper (`ResponsiveBackgroundWrapper`)
Handles the background image switching between desktop and mobile assets:

```dart
class ResponsiveBackgroundWrapper extends StatelessWidget {
  final Widget child;
  final double mobileBreakpoint;
  final bool showLogo;
  final Alignment logoAlignment;
  final EdgeInsets? logoPadding;

  const ResponsiveBackgroundWrapper({
    super.key,
    required this.child,
    this.mobileBreakpoint = 1024,
    this.showLogo = true,
    this.logoAlignment = Alignment.topLeft,
    this.logoPadding,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final bool isDesktop = screenWidth >= mobileBreakpoint;

    final String backgroundImage = isDesktop
        ? 'assets/images/desktopLoginBackground.png'
        : 'assets/images/mobileLoginBackground.png';

    return Stack(
      fit: StackFit.expand,
      children: [
        Align(
          alignment: Alignment.topCenter,
          child: SizedBox(
            height: isDesktop ? screenHeight * 0.8 : screenHeight,
            width: double.infinity,
            child: Image.asset(backgroundImage, fit: BoxFit.cover, scale: 0.65),
          ),
        ),
        SafeArea(
          child: Stack(
            children: [
              if (showLogo)
                Align(
                  alignment: logoAlignment,
                  child: Padding(
                    padding: logoPadding ?? EdgeInsets.only(
                      left: isDesktop ? 42 : 0,
                      top: isDesktop ? 24 : 0,
                    ),
                    child: const AppLogo(),
                  ),
                ),
              Align(
                alignment: Alignment.centerLeft,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: isDesktop ? 1200 : 600),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: isDesktop ? 50 : 24,
                      vertical: isDesktop ? 40 : 24,
                    ),
                    child: child,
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
```

### B. Login Form Wrapper (`NexScholarsLoginFormWidget`)
Handles social auth logins, animated input forms, and hover/shine micro-animations.

#### Layout Constraints:
- Max Width: `420` (default) or `380` (between screen width `1000` and `1200` px).
- Border Radius: `24` (desktop), `16` (mobile).

#### Social Button Layout (`_SocialButton`):
- Features height: `42`.
- Border color: `AppColors.gray200` (default) and transitions to `AppColors.amber` on hover.
- Scale animation: downscales to `0.97` on press (`GestureDetector`).
- Supported providers: Google, Microsoft, Apple.

#### Text Form Fields:
- Custom styling: `DM Sans` font, size 14.
- Filled color: `AppColors.gray50`.
- Rounded borders: radius `10`.
- Focused border: 1px solid `AppColors.amber`.

#### Animated Login Button:
- Gradient: `AppColors.blue` to `AppColors.blueHover`.
- Custom Hover animation: moves up on Y-axis by `-2.0` px and expands shadow blur radius to `28`.
- **Shine Effect:** A clip-masked diagonal gradient animation that swipes across the button surface upon hover or tap:
```dart
AnimatedBuilder(
  animation: _buttonShineController,
  builder: (context, child) {
    final curvedValue = CurvedAnimation(
      parent: _buttonShineController,
      curve: Curves.easeInOutCubic,
    ).value;
    return Positioned(
      left: curvedValue * 600 - 200,
      top: 0,
      bottom: 0,
      child: Container(
        width: 150,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.transparent,
              Colors.white.withOpacity(0.25),
              Colors.transparent,
            ],
          ),
        ),
      ),
    );
  },
)
```

---

## 5. Asset & Widget Dependency List

To clone this layout, make sure to copy or create:

1. **Required Images/Assets:**
   - `assets/images/desktopLoginBackground.png`
   - `assets/images/mobileLoginBackground.png`
   - `assets/images/google.png`
   - `assets/images/appLogo.png`

2. **Packages Required (`pubspec.yaml`):**
   - `flutter_screenutil` (for responsive `.w`, `.h`, `.sp` sizing)
   - `font_awesome_flutter` (for Microsoft and Apple icons)
   - `shared_preferences` (for login session caching)
   - `go_router` or your preferred routing solution

3. **Core Widget Files:**
   - [auth_view.dart](file:///Users/inurum11/Rishabh_Projects/NexFaculty/lib/nexfaculty/screens/auth/view/auth_view.dart)
   - [login_form_widget.dart](file:///Users/inurum11/Rishabh_Projects/NexFaculty/lib/nexfaculty/screens/auth/view/widget/login_form_widget.dart)
   - [feature_items.dart](file:///Users/inurum11/Rishabh_Projects/NexFaculty/lib/nexfaculty/screens/auth/view/widget/feature_items.dart)
   - [stats_items.dart](file:///Users/inurum11/Rishabh_Projects/NexFaculty/lib/nexfaculty/screens/auth/view/widget/stats_items.dart)
   - [app_logo_common.dart](file:///Users/inurum11/Rishabh_Projects/NexFaculty/lib/nexfaculty/widgets/app_logo_common.dart)
   - [background_Image_Wrapper.dart](file:///Users/inurum11/Rishabh_Projects/NexFaculty/lib/nexfaculty/widgets/background_Image_Wrapper.dart)
   - [app_colors.dart](file:///Users/inurum11/Rishabh_Projects/NexFaculty/lib/nexfaculty/theme/app_colors.dart)
   - [app_strings.dart](file:///Users/inurum11/Rishabh_Projects/NexFaculty/lib/nexfaculty/theme/app_strings.dart)
   - [app_screen.dart](file:///Users/inurum11/Rishabh_Projects/NexFaculty/lib/nexfaculty/theme/app_screen.dart)
