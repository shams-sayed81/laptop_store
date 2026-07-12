# VoltLuxe Market - Comprehensive Project Documentation

Welcome to the central developer documentation for **VoltLuxe Market**, a premium high-end laptop store application designed for Android, iOS, and Flutter Web. 

---

## 1. Project Overview

### Description
**VoltLuxe Market** is a state-of-the-art e-commerce platform specializing in premium laptops (Gaming, Ultrabooks, Creator stations, and Workstations). It features an interactive catalog, side-by-side product comparison, certified third-party storefront profiles, an AI-powered shopping assistant, loyalty rewards tracking, orders invoices moderation, and fully responsive Admin and Seller management consoles.

### Supported Platforms
- **Android**: Fully optimized touch-native flows, adaptive layout structures, and system overlays.
- **iOS**: High-performance Cupertino-style animations, native scroll behaviors, and responsive margins.
- **Flutter Web**: Custom grid adapters, multi-column panels, sidebars, interactive hover effects, desktop-optimized forms, and invoice printing modules.

### Core Technologies & Package Ecosystem
- **Framework**: Flutter SDK (v3.9.2+ / Dart 3)
- **State Management**: `flutter_bloc` (v8.1.6) implementation of the Cubit architecture for clean, reactive unidirectional data flows.
- **Routing**: `go_router` (v14.3.0) for declarative, URL-based deep-linking paths, nested shell routes, and state-driven authentication redirections.
- **Dependency Injection**: `get_it` (v8.0.3) service locator coupled with `injectable` (v2.5.0) for automated code-generation of DI configuration bindings.
- **Network Layer**: `dio` (v5.7.0) http client with custom request/response logging, centralized error adapters, and interceptors for authorization headers.
- **UI & Aesthetics**:
  - `google_fonts` (v6.2.1) loaded dynamically (Outfit and Orbitron).
  - `fl_chart` (v0.70.0) for high-performance dashboard analytics graphics (line, bar, and pie charts).
  - `shared_preferences` (v2.2.3) for persistent storage of user settings (ThemeMode, Locale, notification preferences).
  - `url_launcher` (v6.3.2) for opening storefront phone links, coordinate markers, and invoices.
- **Localization**: `flutter_localizations` combined with standard ARB templates for instant, restart-free English & Arabic (LTR/RTL) rendering.

---

## 2. Architecture & Design System

The application is structured following strict **Clean Architecture** patterns, ensuring modularity, scalability, and testability.

```
+-------------------------------------------------------------+
| Presentation Layer: Pages, Widgets, Cubits (UI State)        |
+------------------------------+------------------------------+
                               |
                               v
+-------------------------------------------------------------+
| Domain Layer: Entities, Use Cases, Repository Contracts     |
+------------------------------+------------------------------+
                               ^
                               |
+-------------------------------------------------------------+
| Data Layer: Models, Repository Impls, Remote/Local Sources  |
+-------------------------------------------------------------+
```

### Layer Breakdown
1. **Presentation Layer**: 
   - UI views (`Pages` and `Widgets`) observe state states exposed by `Cubits`.
   - Adapts dynamically to screen size (Mobile vs. Desktop Web viewports).
2. **Domain Layer**:
   - Contains pure business rules, entities (e.g., `Laptop`, `OrderModel`, `User`), and repository contracts.
   - Independent of external frameworks, databases, or UI details.
3. **Data Layer**:
   - Implements domain repository interfaces.
   - Communicates with local storages (`SharedPreferences`), the simulated in-memory `MockDatabase`, or the network endpoints (`ApiClient`).

### State Management (Cubit Pattern)
Each feature defines a focused `Cubit` that emits immutable states extending `Equatable`.
- UI updates are scoped using `BlocBuilder` and `BlocListener` to avoid unnecessary repaints.
- Stream-based notifications allow reactive components (like Cart counters or Wishlist icons) to update immediately across different screens.

### Dependency Injection
- Service registrations are annotated with `@injectable`, `@singleton`, or `@factoryMethod`.
- Dependency graphs are resolved during startup by calling `configureDependencies()` in `lib/core/di/injection.dart`.

### Routing configuration
Defined in `lib/core/router/app_router.dart`. It implements:
- **Splash & Onboarding Routing**: Handles initial checks and walkthrough screens.
- **Auth Gate Redirection**: Automatically redirects unauthorized sessions to `/login`.
- **Role-Based Routing**: Renders `/admin` for administrators, `/seller` for stores, and `/` (main ShellRoute) for standard customers.

### Theme & Styling System
Located in `lib/core/theme/`. Visual tokens are defined in `lib/core/theme/design_system.dart`:
- **Typography**: Google Fonts Outfit (headings/body) and Orbitron (numbers/price specs).
- **Dark Theme Palette**: Sleek neon aesthetic with Glowing Cyan (`0xFF00F2FE`), Deep Purple (`0xFF7F00FF`), Electric Blue (`0xFF4FACFE`), and dark background (`0xFF080B10`).
- **Light Theme Palette**: Clean premium slate colors with Midnight Blue (`0xFF1E293B`) and Royal Blue (`0xFF2563EB`).
- **Design Tokens**: Standardized 8px grid spacing, glassmorphism filters (`glass_card.dart`), and custom glows (`glow_container.dart`).

---

## 3. Mobile Application Screens

Here is the list of all implemented mobile screens:

### 1. Splash Screen
- **Screen Name**: `SplashPage`
- **Purpose**: App entry and branding.
- **Main Functionality**: Displays custom logo animations and checks persistent authentication state.
- **Navigation Flow**: Routes to `OnboardingPage` (new installation) or `LoginPage` / `HomePage` (based on authentication session).
- **Related Cubit**: `AuthCubit`

### 2. Onboarding Screen
- **Screen Name**: `OnboardingPage`
- **Purpose**: Slideshow presentation of key value propositions.
- **Main Functionality**: Displays interactive swipes detailing the AI assistant, premium catalog features, and verified escrow transactions.
- **Navigation Flow**: Routes to `LoginPage` upon completion.
- **Related Cubit**: `AuthCubit`

### 3. Login Screen
- **Screen Name**: `LoginPage`
- **Purpose**: User Authentication entry.
- **Main Functionality**: Validation of email/password input fields, password visibility toggles, and login action triggers.
- **Navigation Flow**: Can navigate to `RegisterPage`, `ForgotPasswordPage`, or dashboard home.
- **Related Cubit**: `AuthCubit`

### 4. Registration Screen
- **Screen Name**: `RegisterPage`
- **Purpose**: Create a new account.
- **Main Functionality**: Register credentials and select user role (Customer vs. Seller).
- **Navigation Flow**: Can redirect to `LoginPage` or proceed to registration verification.
- **Related Cubit**: `AuthCubit`

### 5. Forgot Password Screen
- **Screen Name**: `ForgotPasswordPage`
- **Purpose**: Initiate account recovery.
- **Main Functionality**: Requests user's registered email to send password recovery OTP codes.
- **Navigation Flow**: Directs to `OtpPage` upon validation.
- **Related Cubit**: `AuthCubit`

### 6. OTP Verification Screen
- **Screen Name**: `OtpPage`
- **Purpose**: Verify user ownership via code.
- **Main Functionality**: Implements 6-character code input field with invalid attempt error codes.
- **Navigation Flow**: Routes to `ResetPasswordPage` after successful validation.
- **Related Cubit**: `AuthCubit`

### 7. Reset Password Screen
- **Screen Name**: `ResetPasswordPage`
- **Purpose**: Save a new password.
- **Main Functionality**: Input fields for a new password and confirmation with validation checks.
- **Navigation Flow**: Routes to `LoginPage` on success.
- **Related Cubit**: `AuthCubit`

### 8. Customer Home Screen
- **Screen Name**: `HomePage`
- **Purpose**: Central hub for customers.
- **Main Functionality**: Interactive banners carousel, horizontal category listings, a "Hot Deals" grid, brand filters, and top certified stores list.
- **Navigation Flow**: Tap actions route to specific brand pages, store details, or product details pages.
- **Related Cubits**: `CatalogCubit`, `WishlistCubit`

### 9. Category Listings Screen
- **Screen Name**: `CategoriesPage`
- **Purpose**: Catalog category browser.
- **Main Functionality**: Filter and search laptops by specific category folders (Gaming, Creator, Ultra-thin, Office Workstations).
- **Navigation Flow**: Clicking a category triggers a pre-filtered transition to the `SearchPage`.
- **Related Cubit**: `CatalogCubit`

### 10. Brands Browser Screen
- **Screen Name**: `BrandsPage`
- **Purpose**: Brand list grid.
- **Main Functionality**: Displays listing logos for key manufacturers (Apple, Dell, Asus, Lenovo, HP, MSI, etc.).
- **Navigation Flow**: Opens `SearchPage` with brand filters pre-applied.
- **Related Cubit**: `CatalogCubit`

### 11. Stores Browser Screen
- **Screen Name**: `StoresPage`
- **Purpose**: Vendor directories.
- **Main Functionality**: Grid listing of all certified third-party stores with logo visuals and rating stars.
- **Navigation Flow**: Navigates to `StoreDetailsPage`.
- **Related Cubit**: `CatalogCubit`

### 12. Store Details Screen
- **Screen Name**: `StoreDetailsPage`
- **Purpose**: Individual store profile view.
- **Main Functionality**: Store metadata header (cover image, contact info), and tabs displaying the store's inventory catalog, reviews, and active coupons.
- **Navigation Flow**: Products navigate to `ProductDetailsPage`; coupon codes can be copied.
- **Related Cubits**: `CatalogCubit`, `SellerCubit` (for store specific stats)

### 13. Product Details Screen
- **Screen Name**: `ProductDetailsPage`
- **Purpose**: Product details view.
- **Main Functionality**: Image gallery carousel, specifications checklist, seller metadata cards, add-to-cart/wishlist buttons, spec comparison triggers, and user reviews feed.
- **Navigation Flow**: Compare triggers route to `ComparePage`; checkout triggers navigate to `CartPage`.
- **Related Cubits**: `ProductDetailsCubit`, `CartCubit`, `WishlistCubit`, `CompareCubit`

### 14. Product Comparison Screen
- **Screen Name**: `ComparePage`
- **Purpose**: Side-by-side specs analyzer.
- **Main Functionality**: Displays comparison tables (Brand, CPU, GPU, RAM, Storage, Screen, Price, Ratings) for chosen laptops.
- **Navigation Flow**: Removes or replaces products, navigates back to details page.
- **Related Cubit**: `CompareCubit`

### 15. Search & Filter Screen
- **Screen Name**: `SearchPage`
- **Purpose**: Advanced catalog lookup.
- **Main Functionality**: Live text search matching brands, models, and specs. Side panels/sheets provide range sliders for pricing, brand chips, category tags, rating stars filters, and sorting parameters (Price low-high, high-low, top rated).
- **Navigation Flow**: Tap listings navigate to `ProductDetailsPage`.
- **Related Cubit**: `SearchCubit`

### 16. AI Chat Assistant Screen
- **Screen Name**: `AiChatPage`
- **Purpose**: Interactive shopping guidance.
- **Main Functionality**: Real-time conversational panel with an assistant simulating natural language processing, automated product matching based on budget constraints, and direct item checkouts.
- **Navigation Flow**: Product suggestions embed clickable links that navigate to `ProductDetailsPage`.
- **Related Cubit**: `CatalogCubit`

### 17. Nearby Stores Outlets Screen
- **Screen Name**: `NearbyStoresPage`
- **Purpose**: Physical location finder.
- **Main Functionality**: List layout of physical stores displaying exact address fields, working hours, and computed distance parameters in kilometers.
- **Navigation Flow**: Includes action buttons to launch map navigations or dial customer support numbers.
- **Related Cubit**: `CatalogCubit`

### 18. Wishlist Screen
- **Screen Name**: `WishlistPage`
- **Purpose**: Saved items collection.
- **Main Functionality**: Lists user-bookmarked items with responsive remove options and add-to-cart transitions.
- **Navigation Flow**: Connects back to `ProductDetailsPage` or `CartPage`.
- **Related Cubit**: `WishlistCubit`

### 19. Shopping Cart Screen
- **Screen Name**: `CartPage`
- **Purpose**: Basket manager.
- **Main Functionality**: Lists added items with quantity selectors, promo code input verification, tax estimation, and cost summary calculations.
- **Navigation Flow**: Navigates to `CheckoutPage`.
- **Related Cubit**: `CartCubit`

### 20. Checkout Screen
- **Screen Name**: `CheckoutPage`
- **Purpose**: Delivery settings page.
- **Main Functionality**: Input fields for shipping addresses, contact numbers, and selector for shipping carriers (Standard vs. Express Courier).
- **Navigation Flow**: Proceeds to `PaymentPage` with packed purchase metadata.
- **Related Cubits**: `CartCubit`, `OrderCubit`

### 21. Payment Gateway Screen
- **Screen Name**: `PaymentPage`
- **Purpose**: Credit card transaction gateway.
- **Main Functionality**: Interactive credit card form fields (Card number, expiry, CVV, Cardholder Name) with formatting logic.
- **Navigation Flow**: Places order, clears checkout cart, and redirects to customer `OrdersPage` upon success.
- **Related Cubits**: `CartCubit`, `OrderCubit`

### 22. Customer Orders Screen
- **Screen Name**: `OrdersPage`
- **Purpose**: Track purchase history.
- **Main Functionality**: List of placed orders filtered by active status (Pending, Dispatched, Delivered, Cancelled).
- **Navigation Flow**: Tap actions route to detailed order trackers.
- **Related Cubit**: `OrderCubit`

### 23. Order Details Screen
- **Screen Name**: `OrderDetailsPage`
- **Purpose**: Detailed tracking summary.
- **Main Functionality**: Displays invoice details, shipping address, payment method, itemized costs, and an interactive vertical tracker timeline representing shipment phases.
- **Navigation Flow**: Click items to view specifications; access review options for delivered items.
- **Related Cubits**: `OrderCubit`, `ReviewsCubit`

### 24. Notification Feed Screen
- **Screen Name**: `NotificationsPage`
- **Purpose**: App alerts history.
- **Main Functionality**: Divided listing of alerts (Offers, Orders status, Stock restocks) with single-clear options.
- **Navigation Flow**: Alert entries navigate to the related screens.
- **Related Cubit**: `UserCubit`

### 25. Edit Profile Screen
- **Screen Name**: `EditProfilePage`
- **Purpose**: Manage account metadata.
- **Main Functionality**: Update personal details (Avatar image URL, display name, support phone number).
- **Navigation Flow**: Returns to profile view upon saving changes.
- **Related Cubit**: `UserCubit`

### 26. Loyalty Rewards Screen
- **Screen Name**: `LoyaltyRewardsPage`
- **Purpose**: Rewards point program.
- **Main Functionality**: Displays user tier, points balance, points history ledger, and interactive coupon generators to redeem rewards points.
- **Navigation Flow**: Generated vouchers can be copied for use in `CartPage`.
- **Related Cubit**: `UserCubit`

### 27. Settings Screen
- **Screen Name**: `SettingsPage`
- **Purpose**: User preferences center.
- **Main Functionality**: Persistent switches for dark/light themes, localization language (English vs. Arabic), notifications state, and privacy settings.
- **Navigation Flow**: Instantly updates layouts and locales, routes to `AboutPage` or `HelpCenterPage`.
- **Related Cubit**: `SettingsCubit`

### 28. Review Form Screen
- **Screen Name**: `ReviewFormPage`
- **Purpose**: Submit customer feedback.
- **Main Functionality**: Star rating selection, input form for text feedback, and photo attachments container.
- **Navigation Flow**: Navigates back to the previous screen on submission.
- **Related Cubit**: `ReviewsCubit`

---

## 4. Web Application Layouts & Dashboards

VoltLuxe Market implements dedicated desktop web interfaces tailored for administrative and vendor tasks.

### Responsive Adapter Model
Instead of stretching mobile layouts, screens like `AdminDashboardPage` and `SellerDashboardPage` dynamically branch view execution based on viewport size:
- **Mobile width viewports** render `AdminMobileView` or `SellerMobileView` with single-column layouts and bottom sheets.
- **Desktop width viewports** load `AdminWebView` or `SellerWebView` featuring permanent navigation sidebars, multi-column metrics, and expanded data tables.

```
Viewport Width Check
   |
   +---> Width < 800  ====> Mobile Layout: Bottom-Sheets, Collapsed lists
   |
   +---> Width >= 800 ====> Web Layout: Sidebars, Data Tables, Charts, Multi-Column Panels
```

### Shared Features
- **Localization**: Instant translation between English and Arabic, with layout direction flipping dynamically (LTR/RTL) for all sidebar menus and grids.
- **Theme Consistency**: Full dark/light mode compliance using `DesignSystem` visual tokens.
- **State Synchronicity**: Shared cubits ensure that edits made in dialogs reflect immediately on the main dashboard screen.

---

### Admin Dashboard (Desktop Web View)
Modularized into sub-panels inside the desktop sidebar navigation:

1. **Overview Panel**:
   - **Announcements**: An editor to broadcast notifications to the storefront.
   - **Metrics Grid**: Low stock counters, active user counts, and pending request totals.
   - **Analytical Charts**: Line charts for monthly revenues and pie charts representing order status splits.
2. **Sellers Manager**:
   - **Registration Requests**: Moderate onboarding requests from third-party sellers with "Approve" and "Reject" triggers.
   - **Active Stores Directory**: View details of verified storefronts, and suspend stores if needed.
3. **Products Catalog**:
   - **Global Catalog Table**: List all laptops, adjust catalog prices, or toggle "Hot Deal" visibility.
4. **Categories & Brands Panel**:
   - **Taxonomy Manager**: Forms to add, rename, or delete category and brand tags globally.
5. **Coupons Manager**:
   - **Promotions Creation**: Form to issue platform-wide promo codes, set expiry dates, choose discount types, and monitor usage limits.
6. **Orders & Customers Management**:
   - **Auditing lists**: Review all platform transactions, view buyer addresses, and block/unblock customer accounts.
7. **Platform Configuration Settings**:
   - Adjust global parameters like platform tax rates, baseline shipping costs, and moderation controls for customer reviews.
   - Includes a mock "Export to Excel" action that generates a CSV string of platform metrics.

---

### Seller Dashboard (Desktop Web View)
Modularized into tab panels inside the seller profile dashboard:

1. **Store Overview Panel**:
   - Displays seller-specific KPIs (Today's Revenue, Total Sales Volume, Store Rating, and Low Stock Alerts).
   - Shows localized analytics charts for store sales.
2. **My Inventory Catalog**:
   - Lists store-specific laptops, stock counts, and prices.
   - Includes a popup form to add new products to the catalog (fields: Model Name, Brand, Price, Stock, Image link, CPU, RAM, and Storage).
   - Dialogs to edit product details and adjust stock counts.
3. **Orders & Invoices**:
   - Lists incoming orders, customer addresses, and order payment methods.
   - Action buttons to accept or reject pending orders.
   - Provides a "Mark Delivered" button for dispatched shipments and a print invoice button simulating receipt layouts.
4. **Reviews Feed**:
   - View comments left by buyers on the store's products.
   - Form to submit replies directly to buyer reviews.
5. **Promotions Manager**:
   - Create coupons specific to the store (e.g., discount codes applied at checkout).
6. **Storefront Settings**:
   - Manage the public profile of the store (email, customer support phone, working hours, delivery courier fees, and storefront cover image).

---

## 5. User Roles & Access Matrix

The application supports three distinct user roles:

| Access Area / Action | Customer | Seller | Admin |
| :--- | :---: | :---: | :---: |
| Browse Laptops, Search & Compare | Yes | Yes | Yes |
| Ask AI Shopping Assistant | Yes | Yes | Yes |
| Add to Cart, Checkout, and Pay | Yes | No | No |
| Write Reviews & Redeem Loyalty Points | Yes | No | No |
| Register Storefront Profile | No | Yes | No |
| Add, Edit, or Delete Store Products | No | Yes | Yes |
| Adjust Store Stock levels | No | Yes | Yes |
| Accept/Reject Store Orders | No | Yes | No |
| Edit Store Details & Courier Fees | No | Yes | Yes |
| Respond to Customer Reviews | No | Yes | No |
| Approve/Reject New Seller Requests | No | No | Yes |
| Suspend Stores & Block Customers | No | No | Yes |
| Edit Global Platform Tax & Shipping Fees | No | No | Yes |
| Moderate Reviews (Flag / Hide) | No | No | Yes |

---

## 6. Categorized Features Checklist

VoltLuxe Market implements the following features:

### Authentication
- Splash page redirect.
- Walkthrough onboarding slides.
- Email/Password login.
- Register with custom user roles (Customer vs. Seller).
- Recover password via mock OTP code generation.

### Catalog & Browse
- **Home**: Banners carousel, category chips, Hot Deals, brand filters, and certified stores.
- **Products**: Grid listings with active filter states and badge tags.
- **Categories**: Browse products by category tags.
- **Brands**: Filter items by brand logos.
- **Stores**: Listing of certified storefronts.
- **Product Details**: Specifications lists, seller info, and dynamic user ratings.
- **Rich Specs**: Dedicated section for detailed specs (CPU, GPU, RAM, Storage details).
- **Product Gallery**: Horizontal gallery carousels with placeholder support.

### AI & Location
- **AI Shopping Assistant**: Dialog view simulating natural language product suggestions based on user budget constraints.
- **Nearby Stores**: List of physical store outlets showing distances computed dynamically in kilometers.

### Cart, Wishlist, & Checkout
- **Reviews**: Star selectors, text fields, and photo attachments.
- **Wishlist**: Bookmark items, synchronized across screens.
- **Cart**: Quantity selectors, discount coupon application, and tax calculations.
- **Checkout**: Delivery address fields and courier carriers selection.
- **Orders**: Invoice lists, status trackers, and delivery timeline progress.

### Settings & User Loyalty
- **Notifications**: Alerts feed for promo campaigns, restocks, and order updates.
- **Loyalty Points**: Rewards point tracking, tiers system, and coupon generator.
- **Compare Laptops**: Side-by-side comparison tables.
- **Search**: Auto-complete search with advanced filters (price range sliders, rating chips).
- **Settings**: Dynamic toggle for dark/light themes, locale switcher, and notification controls.

---

## 7. Future-Ready Architecture & API Status

The application is structured to simplify transition from mock data sources to live backend APIs.

```
Repositories Interfaces (Contracts)
         ^
         |  (DI Binding Swap)
         +-----> ApiClient (Dio / Live REST Endpoints)
         +-----> MockDatabase (In-Memory Session Cache)
```

### Future-Ready Layers
- **Contracts Injection**: Cubits depend on abstract repository classes (contracts) rather than concrete implementations. This allows switching from mock repositories to live network repositories by editing the DI bindings.
- **Serialized Entities**: All entities define `fromJson()` and `toJson()` methods, preparing them for serialization with REST APIs.
- **Network Stack**: A configured `ApiClient` (using Dio) is prepared with base URLs, interceptors, error handling, and timeout configurations.

### API Integration Status
- **Connected APIs**: None. The platform runs in simulated demo mode.
- **Pending APIs**: Authentication endpoints, Catalog endpoints, Cart/Wishlist storage syncing, Checkout payment processing, Admin configuration saves, and Seller stock updates.
- **Mock Implementations**: Managed in `lib/core/mock/mock_database.dart`. It stores lists of laptops, orders, customers, reviews, active coupons, and seller registration requests in memory, allowing read/write actions to persist during the application session.

---

## 8. Conclusion

VoltLuxe Market is a scalable, maintainable, and production-ready application:
1. **Uncoupled Layers**: Clean architecture separates UI presentation from business logic and database interfaces, minimizing risks when updating components.
2. **Predictable State**: The Cubit pattern ensures predictable state transitions, simplifying testing and debugging.
3. **Responsive Adaptability**: Dynamically branches code execution to load layout structures optimized for mobile screens or desktop web viewports.
4. **Localization & Accessibility**: Native English & Arabic support includes RTL layout flipping, preparing the app for localization requirements.
5. **Modern Aesthetics**: Premium styling elements (neon glows, glassmorphism, responsive charts) create a premium user experience.
