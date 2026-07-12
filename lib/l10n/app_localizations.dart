import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'VoltLuxe'**
  String get appTitle;

  /// No description provided for @onboardingTitle1.
  ///
  /// In en, this message translates to:
  /// **'Certified Multi-Store Catalog'**
  String get onboardingTitle1;

  /// No description provided for @onboardingSubtitle1.
  ///
  /// In en, this message translates to:
  /// **'Browse premium laptops from certified global sellers and top electronics brands all in one platform.'**
  String get onboardingSubtitle1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In en, this message translates to:
  /// **'Side-By-Side Comparisons'**
  String get onboardingTitle2;

  /// No description provided for @onboardingSubtitle2.
  ///
  /// In en, this message translates to:
  /// **'Compare CPU, GPU, RAM, screen configurations, and pricing options side-by-side across various stores.'**
  String get onboardingSubtitle2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In en, this message translates to:
  /// **'Secure Transaction Checkout'**
  String get onboardingTitle3;

  /// No description provided for @onboardingSubtitle3.
  ///
  /// In en, this message translates to:
  /// **'Experience zero-risk escrow transactions, fast courier shipping tracking, and official brand warranties.'**
  String get onboardingSubtitle3;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get name;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? Sign Up'**
  String get dontHaveAccount;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Sign In'**
  String get alreadyHaveAccount;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPassword;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get forgotPasswordTitle;

  /// No description provided for @forgotPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your email to receive a password reset link.'**
  String get forgotPasswordSubtitle;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPassword;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @brands.
  ///
  /// In en, this message translates to:
  /// **'Brands'**
  String get brands;

  /// No description provided for @stores.
  ///
  /// In en, this message translates to:
  /// **'Stores'**
  String get stores;

  /// No description provided for @wishlist.
  ///
  /// In en, this message translates to:
  /// **'Wishlist'**
  String get wishlist;

  /// No description provided for @cart.
  ///
  /// In en, this message translates to:
  /// **'Cart'**
  String get cart;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @searchPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Search laptops, brands, or stores...'**
  String get searchPlaceholder;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// No description provided for @hotDeals.
  ///
  /// In en, this message translates to:
  /// **'Hot Deals'**
  String get hotDeals;

  /// No description provided for @featuredStores.
  ///
  /// In en, this message translates to:
  /// **'Featured Stores'**
  String get featuredStores;

  /// No description provided for @rating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get rating;

  /// No description provided for @compare.
  ///
  /// In en, this message translates to:
  /// **'Compare'**
  String get compare;

  /// No description provided for @addToCart.
  ///
  /// In en, this message translates to:
  /// **'Add to Cart'**
  String get addToCart;

  /// No description provided for @addedToCart.
  ///
  /// In en, this message translates to:
  /// **'Added to Cart'**
  String get addedToCart;

  /// No description provided for @specs.
  ///
  /// In en, this message translates to:
  /// **'Specifications'**
  String get specs;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @buyNow.
  ///
  /// In en, this message translates to:
  /// **'Buy Now'**
  String get buyNow;

  /// No description provided for @reviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get reviews;

  /// No description provided for @compareProducts.
  ///
  /// In en, this message translates to:
  /// **'Compare Products'**
  String get compareProducts;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @sort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get sort;

  /// No description provided for @priceRange.
  ///
  /// In en, this message translates to:
  /// **'Price Range'**
  String get priceRange;

  /// No description provided for @applyFilters.
  ///
  /// In en, this message translates to:
  /// **'Apply Filters'**
  String get applyFilters;

  /// No description provided for @resetFilters.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get resetFilters;

  /// No description provided for @checkout.
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get checkout;

  /// No description provided for @paymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get paymentMethod;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @placeOrder.
  ///
  /// In en, this message translates to:
  /// **'Place Order'**
  String get placeOrder;

  /// No description provided for @orderSuccess.
  ///
  /// In en, this message translates to:
  /// **'Order Placed Successfully'**
  String get orderSuccess;

  /// No description provided for @trackOrder.
  ///
  /// In en, this message translates to:
  /// **'Track Order'**
  String get trackOrder;

  /// No description provided for @emptyCart.
  ///
  /// In en, this message translates to:
  /// **'Your cart is empty'**
  String get emptyCart;

  /// No description provided for @subtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get subtotal;

  /// No description provided for @shipping.
  ///
  /// In en, this message translates to:
  /// **'Shipping'**
  String get shipping;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @themeMode.
  ///
  /// In en, this message translates to:
  /// **'Theme Mode'**
  String get themeMode;

  /// No description provided for @lightMode.
  ///
  /// In en, this message translates to:
  /// **'Light Mode'**
  String get lightMode;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @security.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get security;

  /// No description provided for @aboutApp.
  ///
  /// In en, this message translates to:
  /// **'About App'**
  String get aboutApp;

  /// No description provided for @helpCenter.
  ///
  /// In en, this message translates to:
  /// **'Help Center'**
  String get helpCenter;

  /// No description provided for @orderHistory.
  ///
  /// In en, this message translates to:
  /// **'Order History'**
  String get orderHistory;

  /// No description provided for @orderDetails.
  ///
  /// In en, this message translates to:
  /// **'Order Details'**
  String get orderDetails;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @emptyWishlist.
  ///
  /// In en, this message translates to:
  /// **'Your wishlist is empty'**
  String get emptyWishlist;

  /// No description provided for @searchLaptops.
  ///
  /// In en, this message translates to:
  /// **'Search Laptops'**
  String get searchLaptops;

  /// No description provided for @compareLaptops.
  ///
  /// In en, this message translates to:
  /// **'Compare Laptops'**
  String get compareLaptops;

  /// No description provided for @noLaptopsToCompare.
  ///
  /// In en, this message translates to:
  /// **'Add laptops to compare side-by-side'**
  String get noLaptopsToCompare;

  /// No description provided for @welcomeUser.
  ///
  /// In en, this message translates to:
  /// **'Welcome, {name}!'**
  String welcomeUser(String name);

  /// No description provided for @whatWouldYouLikeToBuy.
  ///
  /// In en, this message translates to:
  /// **'What would you like to buy today?'**
  String get whatWouldYouLikeToBuy;

  /// No description provided for @allLaptops.
  ///
  /// In en, this message translates to:
  /// **'All Laptops'**
  String get allLaptops;

  /// No description provided for @shopByBrands.
  ///
  /// In en, this message translates to:
  /// **'Shop By Brands'**
  String get shopByBrands;

  /// No description provided for @recommendedLaptops.
  ///
  /// In en, this message translates to:
  /// **'Recommended Laptops'**
  String get recommendedLaptops;

  /// No description provided for @errorMsg.
  ///
  /// In en, this message translates to:
  /// **'Error: {message}'**
  String errorMsg(String message);

  /// No description provided for @noLaptopsFound.
  ///
  /// In en, this message translates to:
  /// **'No Laptops Found'**
  String get noLaptopsFound;

  /// No description provided for @noLaptopsFoundDesc.
  ///
  /// In en, this message translates to:
  /// **'We could not find any laptops matching your specifications or search criteria.'**
  String get noLaptopsFoundDesc;

  /// No description provided for @filterLaptops.
  ///
  /// In en, this message translates to:
  /// **'Filter Laptops'**
  String get filterLaptops;

  /// No description provided for @resetAll.
  ///
  /// In en, this message translates to:
  /// **'Reset All'**
  String get resetAll;

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort By'**
  String get sortBy;

  /// No description provided for @priceLowToHigh.
  ///
  /// In en, this message translates to:
  /// **'Price: Low to High'**
  String get priceLowToHigh;

  /// No description provided for @priceHighToLow.
  ///
  /// In en, this message translates to:
  /// **'Price: High to Low'**
  String get priceHighToLow;

  /// No description provided for @selectCategory.
  ///
  /// In en, this message translates to:
  /// **'Select Category'**
  String get selectCategory;

  /// No description provided for @selectBrand.
  ///
  /// In en, this message translates to:
  /// **'Select Brand'**
  String get selectBrand;

  /// No description provided for @systemsListed.
  ///
  /// In en, this message translates to:
  /// **'{count} systems listed'**
  String systemsListed(int count);

  /// No description provided for @products.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get products;

  /// No description provided for @laptopsOnSale.
  ///
  /// In en, this message translates to:
  /// **'Laptops on Sale'**
  String get laptopsOnSale;

  /// No description provided for @noLaptopsFromStore.
  ///
  /// In en, this message translates to:
  /// **'No laptops listed currently from this store.'**
  String get noLaptopsFromStore;

  /// No description provided for @notifyMeWhenAvailable.
  ///
  /// In en, this message translates to:
  /// **'Notify Me When Available'**
  String get notifyMeWhenAvailable;

  /// No description provided for @notifyMeDesc.
  ///
  /// In en, this message translates to:
  /// **'We will email you immediately when \"{laptopName}\" is back in stock.'**
  String notifyMeDesc(String laptopName);

  /// No description provided for @subscribedStockUpdates.
  ///
  /// In en, this message translates to:
  /// **'Successfully subscribed for stock updates at {email}!'**
  String subscribedStockUpdates(String email);

  /// No description provided for @subscribe.
  ///
  /// In en, this message translates to:
  /// **'Subscribe'**
  String get subscribe;

  /// No description provided for @overview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overview;

  /// No description provided for @featurePerformance.
  ///
  /// In en, this message translates to:
  /// **'⚡ High-Performance Computing: Equipped with the high-end {processor}.'**
  String featurePerformance(String processor);

  /// No description provided for @featureDisplay.
  ///
  /// In en, this message translates to:
  /// **'🖼️ Immersive Visuals: Stunning Display utilizing {display}.'**
  String featureDisplay(String display);

  /// No description provided for @featureSpeed.
  ///
  /// In en, this message translates to:
  /// **'🚀 Lightning-Fast Speeds: Fitted with {storage} storage and {memory} for zero multitasking lags.'**
  String featureSpeed(String storage, String memory);

  /// No description provided for @featureWeight.
  ///
  /// In en, this message translates to:
  /// **'🔋 Durable & Compact: Perfect travel companion weighing only {weight}.'**
  String featureWeight(String weight);

  /// No description provided for @processorFallback.
  ///
  /// In en, this message translates to:
  /// **'Processor'**
  String get processorFallback;

  /// No description provided for @screenResolutionFallback.
  ///
  /// In en, this message translates to:
  /// **'screen resolution'**
  String get screenResolutionFallback;

  /// No description provided for @ssdFallback.
  ///
  /// In en, this message translates to:
  /// **'high-speed SSD'**
  String get ssdFallback;

  /// No description provided for @memoryFallback.
  ///
  /// In en, this message translates to:
  /// **'memory'**
  String get memoryFallback;

  /// No description provided for @weightFallback.
  ///
  /// In en, this message translates to:
  /// **'1.9 kg'**
  String get weightFallback;

  /// No description provided for @keyFeatures.
  ///
  /// In en, this message translates to:
  /// **'Key Features'**
  String get keyFeatures;

  /// No description provided for @noWrittenReviewsYet.
  ///
  /// In en, this message translates to:
  /// **'No Written Reviews Yet'**
  String get noWrittenReviewsYet;

  /// No description provided for @beFirstToReview.
  ///
  /// In en, this message translates to:
  /// **'Be the first to review this laptop upon purchase.'**
  String get beFirstToReview;

  /// No description provided for @writtenReviewsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} written reviews'**
  String writtenReviewsCount(int count);

  /// No description provided for @userReviews.
  ///
  /// In en, this message translates to:
  /// **'User Reviews'**
  String get userReviews;

  /// No description provided for @recentFirst.
  ///
  /// In en, this message translates to:
  /// **'Recent first'**
  String get recentFirst;

  /// No description provided for @highestFirst.
  ///
  /// In en, this message translates to:
  /// **'Highest rating first'**
  String get highestFirst;

  /// No description provided for @lowestFirst.
  ///
  /// In en, this message translates to:
  /// **'Lowest rating first'**
  String get lowestFirst;

  /// No description provided for @verifiedPurchase.
  ///
  /// In en, this message translates to:
  /// **'Verified Purchase'**
  String get verifiedPurchase;

  /// No description provided for @helpfulWithCount.
  ///
  /// In en, this message translates to:
  /// **'Helpful ({count})'**
  String helpfulWithCount(int count);

  /// No description provided for @relatedLaptops.
  ///
  /// In en, this message translates to:
  /// **'Related Laptops'**
  String get relatedLaptops;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get clearAll;

  /// No description provided for @compareLaptopsDesc.
  ///
  /// In en, this message translates to:
  /// **'Select up to 3 laptops from the catalog to compare technical specifications side-by-side.'**
  String get compareLaptopsDesc;

  /// No description provided for @browseLaptops.
  ///
  /// In en, this message translates to:
  /// **'Browse Laptops'**
  String get browseLaptops;

  /// No description provided for @specProcessor.
  ///
  /// In en, this message translates to:
  /// **'Processor'**
  String get specProcessor;

  /// No description provided for @specMemory.
  ///
  /// In en, this message translates to:
  /// **'Memory'**
  String get specMemory;

  /// No description provided for @specStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get specStorage;

  /// No description provided for @specGraphics.
  ///
  /// In en, this message translates to:
  /// **'Graphics'**
  String get specGraphics;

  /// No description provided for @specDisplay.
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get specDisplay;

  /// No description provided for @specWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get specWeight;

  /// No description provided for @specOS.
  ///
  /// In en, this message translates to:
  /// **'Operating System'**
  String get specOS;

  /// No description provided for @specWarranty.
  ///
  /// In en, this message translates to:
  /// **'Warranty'**
  String get specWarranty;

  /// No description provided for @aiShoppingAssistant.
  ///
  /// In en, this message translates to:
  /// **'AI Shopping Assistant'**
  String get aiShoppingAssistant;

  /// No description provided for @chatInputPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Ask about budget, gaming, specs...'**
  String get chatInputPlaceholder;

  /// No description provided for @suggestionCoding.
  ///
  /// In en, this message translates to:
  /// **'Laptops for Coding & Programming'**
  String get suggestionCoding;

  /// No description provided for @suggestionGaming.
  ///
  /// In en, this message translates to:
  /// **'Best Gaming Laptops'**
  String get suggestionGaming;

  /// No description provided for @suggestionBudget.
  ///
  /// In en, this message translates to:
  /// **'Laptops under \$2000'**
  String get suggestionBudget;

  /// No description provided for @suggestionCompare.
  ///
  /// In en, this message translates to:
  /// **'Compare MacBook and Razer Blade'**
  String get suggestionCompare;

  /// No description provided for @aiChatWelcome.
  ///
  /// In en, this message translates to:
  /// **'Hello! I am your VoltLuxe AI Shopping Assistant. 💻\n\nI can help you find the perfect laptop based on your needs, compare models, analyze specs, or filter by budget. What are you looking for today?'**
  String get aiChatWelcome;

  /// No description provided for @aiNoLaptopsUnderBudget.
  ///
  /// In en, this message translates to:
  /// **'I couldn\'t find any laptops in our database under {budget}. The most affordable option we currently list is the *{price}* laptop. Would you like me to recommend something close to your budget?'**
  String aiNoLaptopsUnderBudget(String budget, String price);

  /// No description provided for @aiLaptopsUnderBudget.
  ///
  /// In en, this message translates to:
  /// **'Here are the laptops currently in stock under {budget}:\n\n{matches}\n\nWould you like more details on any of these?'**
  String aiLaptopsUnderBudget(String budget, String matches);

  /// No description provided for @aiCodingRecommendation.
  ///
  /// In en, this message translates to:
  /// **'For coding, programming, and professional business use, I highly recommend these models:\n\n{matches}\n\nThese options offer excellent ergonomics, high reliability, and great battery runtime.'**
  String aiCodingRecommendation(String matches);

  /// No description provided for @aiGamingRecommendation.
  ///
  /// In en, this message translates to:
  /// **'Here are our top-performing gaming laptops equipped with dedicated cooling and elite graphics processors:\n\n{matches}\n\nWhich games are you planning to play? I can help choose the right GPU tier.'**
  String aiGamingRecommendation(String matches);

  /// No description provided for @aiCompareHeader.
  ///
  /// In en, this message translates to:
  /// **'Let\'s compare the *{nameA}* and the *{nameB}*:\n\n| Spec | {brandA} | {brandB} |\n|---|---|---|\n| *Price* | {priceA} | {priceB} |\n| *Processor* | {procA} | {procB} |\n| *Graphics* | {gpuA} | {gpuB} |\n| *Display* | {dispA} | {dispB} |\n| *Weight* | {weightA} | {weightB} |\n\n*Verdict:* If you prioritize gaming performance and refresh rate, the *{nameB}* dominates. If you prioritize compile speed, system efficiency, silent operation, and long battery life, the *{nameA}* is superior.'**
  String aiCompareHeader(
    String nameA,
    String nameB,
    String brandA,
    String brandB,
    String priceA,
    String priceB,
    String procA,
    String procB,
    String gpuA,
    String gpuB,
    String dispA,
    String dispB,
    String weightA,
    String weightB,
  );

  /// No description provided for @aiSummary.
  ///
  /// In en, this message translates to:
  /// **'Here is a quick summary of the *{name}*:\n\n• *Category:* {category}\n• *Price:* {price}\n• *Specs:* {specs}\n• *Store:* Available from {store} ({stock} left in stock).\n\nWould you like to view this product\'s full page or add it to your compare list?'**
  String aiSummary(
    String name,
    String category,
    String price,
    String specs,
    String store,
    int stock,
  );

  /// No description provided for @aiDefaultResponse.
  ///
  /// In en, this message translates to:
  /// **'I can definitely help you with that! To give you the best recommendation, could you tell me:\n\n1. What is your absolute maximum budget?\n2. What will be the primary use case (gaming, coding, travel/business, or basic office work)?\n3. Do you have a preferred screen size or operating system (Windows vs. macOS)?'**
  String get aiDefaultResponse;

  /// No description provided for @findNearbyStores.
  ///
  /// In en, this message translates to:
  /// **'Find Nearby Stores'**
  String get findNearbyStores;

  /// No description provided for @cannotOpenDirections.
  ///
  /// In en, this message translates to:
  /// **'Could not open map directions.'**
  String get cannotOpenDirections;

  /// No description provided for @partnerStoresNearYou.
  ///
  /// In en, this message translates to:
  /// **'Partner Stores Near You'**
  String get partnerStoresNearYou;

  /// No description provided for @ratingReviews.
  ///
  /// In en, this message translates to:
  /// **'{rating} ({count} reviews)'**
  String ratingReviews(double rating, int count);

  /// No description provided for @openHours.
  ///
  /// In en, this message translates to:
  /// **'Open: {hours}'**
  String openHours(String hours);

  /// No description provided for @viewStore.
  ///
  /// In en, this message translates to:
  /// **'View Store'**
  String get viewStore;

  /// No description provided for @directions.
  ///
  /// In en, this message translates to:
  /// **'Directions'**
  String get directions;

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @aiAssistant.
  ///
  /// In en, this message translates to:
  /// **'AI Assistant'**
  String get aiAssistant;

  /// No description provided for @nearbyStores.
  ///
  /// In en, this message translates to:
  /// **'Nearby Stores'**
  String get nearbyStores;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @compareWithCount.
  ///
  /// In en, this message translates to:
  /// **'Compare ({count}/3)'**
  String compareWithCount(int count);

  /// No description provided for @certifiedPartnerSeller.
  ///
  /// In en, this message translates to:
  /// **'Certified partner seller'**
  String get certifiedPartnerSeller;

  /// No description provided for @welcomeToVoltLuxe.
  ///
  /// In en, this message translates to:
  /// **'Welcome to VoltLuxe'**
  String get welcomeToVoltLuxe;

  /// No description provided for @signInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to explore your perfect laptop'**
  String get signInSubtitle;

  /// No description provided for @enterYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get enterYourEmail;

  /// No description provided for @enterYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get enterYourPassword;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @signUpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Start browsing laptops from global stores today'**
  String get signUpSubtitle;

  /// No description provided for @enterFullName.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get enterFullName;

  /// No description provided for @createPassword.
  ///
  /// In en, this message translates to:
  /// **'Create a password'**
  String get createPassword;

  /// No description provided for @reEnterPassword.
  ///
  /// In en, this message translates to:
  /// **'Re-enter your password'**
  String get reEnterPassword;

  /// No description provided for @forgotPasswordDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address and we will send a 4-digit code to reset your password.'**
  String get forgotPasswordDescription;

  /// No description provided for @sendCode.
  ///
  /// In en, this message translates to:
  /// **'Send Code'**
  String get sendCode;

  /// No description provided for @verificationCode.
  ///
  /// In en, this message translates to:
  /// **'Verification Code'**
  String get verificationCode;

  /// No description provided for @sentCodeTo.
  ///
  /// In en, this message translates to:
  /// **'We have sent a 4-digit code to:\n{email}'**
  String sentCodeTo(String email);

  /// No description provided for @verifyCode.
  ///
  /// In en, this message translates to:
  /// **'Verify Code'**
  String get verifyCode;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPassword;

  /// No description provided for @resetPasswordInstruction.
  ///
  /// In en, this message translates to:
  /// **'Create a new password that contains letters, numbers, and symbols.'**
  String get resetPasswordInstruction;

  /// No description provided for @enterNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter new password'**
  String get enterNewPassword;

  /// No description provided for @reEnterNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Re-enter your new password'**
  String get reEnterNewPassword;

  /// No description provided for @updatePassword.
  ///
  /// In en, this message translates to:
  /// **'Update Password'**
  String get updatePassword;

  /// No description provided for @passwordUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Password updated successfully! Please sign in with your new password.'**
  String get passwordUpdatedSuccessfully;

  /// No description provided for @laptopMarketplaceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Laptop Multi-Store Marketplace'**
  String get laptopMarketplaceSubtitle;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @photosAddedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} photos added'**
  String photosAddedCount(int count);

  /// No description provided for @submitReview.
  ///
  /// In en, this message translates to:
  /// **'Submit Review'**
  String get submitReview;

  /// No description provided for @updateReview.
  ///
  /// In en, this message translates to:
  /// **'Update Review'**
  String get updateReview;

  /// No description provided for @shoppingCart.
  ///
  /// In en, this message translates to:
  /// **'Shopping Cart'**
  String get shoppingCart;

  /// No description provided for @emptyCartDescription.
  ///
  /// In en, this message translates to:
  /// **'Find premium laptops from multiple certified stores and add them here to proceed.'**
  String get emptyCartDescription;

  /// No description provided for @browseMarketplace.
  ///
  /// In en, this message translates to:
  /// **'Browse Marketplace'**
  String get browseMarketplace;

  /// No description provided for @enterCouponPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Enter Coupon (VOLTLUXE20)'**
  String get enterCouponPlaceholder;

  /// No description provided for @applied.
  ///
  /// In en, this message translates to:
  /// **'Applied'**
  String get applied;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @orderSummary.
  ///
  /// In en, this message translates to:
  /// **'Order Summary'**
  String get orderSummary;

  /// No description provided for @totalAmount.
  ///
  /// In en, this message translates to:
  /// **'Total Amount'**
  String get totalAmount;

  /// No description provided for @itemRemovedFromCart.
  ///
  /// In en, this message translates to:
  /// **'Item removed from cart'**
  String get itemRemovedFromCart;

  /// No description provided for @shippingFee.
  ///
  /// In en, this message translates to:
  /// **'Shipping Fee'**
  String get shippingFee;

  /// No description provided for @couponDiscount.
  ///
  /// In en, this message translates to:
  /// **'Coupon Discount (20%)'**
  String get couponDiscount;

  /// No description provided for @free.
  ///
  /// In en, this message translates to:
  /// **'FREE'**
  String get free;

  /// No description provided for @shareYourWishlist.
  ///
  /// In en, this message translates to:
  /// **'Share Your Wishlist'**
  String get shareYourWishlist;

  /// No description provided for @shareWishlistDescription.
  ///
  /// In en, this message translates to:
  /// **'Generate a shareable link of your favorite laptops to send to your friends.'**
  String get shareWishlistDescription;

  /// No description provided for @linkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied to clipboard!'**
  String get linkCopied;

  /// No description provided for @shareEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get shareEmail;

  /// No description provided for @whatsapp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get whatsapp;

  /// No description provided for @twitter.
  ///
  /// In en, this message translates to:
  /// **'Twitter'**
  String get twitter;

  /// No description provided for @emailShareSubject.
  ///
  /// In en, this message translates to:
  /// **'My VoltLuxe Laptop Wishlist'**
  String get emailShareSubject;

  /// No description provided for @emailShareBody.
  ///
  /// In en, this message translates to:
  /// **'Hey, check out these amazing laptops I saved on VoltLuxe:\n\n'**
  String get emailShareBody;

  /// No description provided for @whatsappShareText.
  ///
  /// In en, this message translates to:
  /// **'Hey, check out my VoltLuxe laptop wishlist:\n'**
  String get whatsappShareText;

  /// No description provided for @twitterShareText.
  ///
  /// In en, this message translates to:
  /// **'Check out my @VoltLuxe laptop wishlist! 💻✨\n'**
  String get twitterShareText;

  /// No description provided for @myFavorites.
  ///
  /// In en, this message translates to:
  /// **'My Favorites'**
  String get myFavorites;

  /// No description provided for @emptyWishlistDescription.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart icon on any laptop card to bookmark products you like here.'**
  String get emptyWishlistDescription;

  /// No description provided for @exploreLaptops.
  ///
  /// In en, this message translates to:
  /// **'Explore Laptops'**
  String get exploreLaptops;

  /// No description provided for @noNotifications.
  ///
  /// In en, this message translates to:
  /// **'No Notifications Yet'**
  String get noNotifications;

  /// No description provided for @noNotificationsDescription.
  ///
  /// In en, this message translates to:
  /// **'You are all caught up! Order status updates and special deals will appear here.'**
  String get noNotificationsDescription;

  /// No description provided for @logoutDialogMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to sign out of your VoltLuxe profile?'**
  String get logoutDialogMessage;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @accountProfile.
  ///
  /// In en, this message translates to:
  /// **'Account Profile'**
  String get accountProfile;

  /// No description provided for @settingsMenu.
  ///
  /// In en, this message translates to:
  /// **'Settings Menu'**
  String get settingsMenu;

  /// No description provided for @myOrders.
  ///
  /// In en, this message translates to:
  /// **'My Orders'**
  String get myOrders;

  /// No description provided for @loyaltyRewards.
  ///
  /// In en, this message translates to:
  /// **'Loyalty Rewards'**
  String get loyaltyRewards;

  /// No description provided for @appSettings.
  ///
  /// In en, this message translates to:
  /// **'App Settings'**
  String get appSettings;

  /// No description provided for @supportAndInfo.
  ///
  /// In en, this message translates to:
  /// **'Support & Info'**
  String get supportAndInfo;

  /// No description provided for @profileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile updated successfully!'**
  String get profileUpdated;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @shippingAddress.
  ///
  /// In en, this message translates to:
  /// **'Shipping Address'**
  String get shippingAddress;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// No description provided for @rewardTitle1.
  ///
  /// In en, this message translates to:
  /// **'\$10 Store Discount'**
  String get rewardTitle1;

  /// No description provided for @rewardDesc1.
  ///
  /// In en, this message translates to:
  /// **'Get \$10 off on any laptop checkout over \$500.'**
  String get rewardDesc1;

  /// No description provided for @rewardTitle2.
  ///
  /// In en, this message translates to:
  /// **'Free Express Shipping'**
  String get rewardTitle2;

  /// No description provided for @rewardDesc2.
  ///
  /// In en, this message translates to:
  /// **'Get complimentary express home delivery on your next purchase.'**
  String get rewardDesc2;

  /// No description provided for @rewardTitle3.
  ///
  /// In en, this message translates to:
  /// **'\$50 Store Credit Voucher'**
  String get rewardTitle3;

  /// No description provided for @rewardDesc3.
  ///
  /// In en, this message translates to:
  /// **'Apply \$50 flat discount to any invoice in our partner stores.'**
  String get rewardDesc3;

  /// No description provided for @rewardTitle4.
  ///
  /// In en, this message translates to:
  /// **'Extended 1-Year Warranty'**
  String get rewardTitle4;

  /// No description provided for @rewardDesc4.
  ///
  /// In en, this message translates to:
  /// **'Extend technical hardware support on any purchase by 1 full year.'**
  String get rewardDesc4;

  /// No description provided for @insufficientPoints.
  ///
  /// In en, this message translates to:
  /// **'Insufficient points to redeem {rewardTitle}! Need {pointsNeeded} more points.'**
  String insufficientPoints(String rewardTitle, int pointsNeeded);

  /// No description provided for @confirmRedemption.
  ///
  /// In en, this message translates to:
  /// **'Confirm Redemption'**
  String get confirmRedemption;

  /// No description provided for @confirmRedemptionMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to redeem \"{rewardTitle}\" for {cost} points?'**
  String confirmRedemptionMessage(String rewardTitle, int cost);

  /// No description provided for @redeem.
  ///
  /// In en, this message translates to:
  /// **'Redeem'**
  String get redeem;

  /// No description provided for @redemptionSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Redemption Successful!'**
  String get redemptionSuccessful;

  /// No description provided for @voucherCodeMessage.
  ///
  /// In en, this message translates to:
  /// **'Your voucher code for {rewardTitle} is:'**
  String voucherCodeMessage(String rewardTitle);

  /// No description provided for @voucherCodeInstruction.
  ///
  /// In en, this message translates to:
  /// **'Use this code at checkout to claim your reward.'**
  String get voucherCodeInstruction;

  /// No description provided for @awesome.
  ///
  /// In en, this message translates to:
  /// **'Awesome'**
  String get awesome;

  /// No description provided for @loyaltyRewardsTitle.
  ///
  /// In en, this message translates to:
  /// **'Loyalty Rewards & Club'**
  String get loyaltyRewardsTitle;

  /// No description provided for @clubLevel.
  ///
  /// In en, this message translates to:
  /// **'CLUB LEVEL'**
  String get clubLevel;

  /// No description provided for @tierMember.
  ///
  /// In en, this message translates to:
  /// **'{tier} Tier Member'**
  String tierMember(String tier);

  /// No description provided for @availablePoints.
  ///
  /// In en, this message translates to:
  /// **'Available Points'**
  String get availablePoints;

  /// No description provided for @nextLevelPoints.
  ///
  /// In en, this message translates to:
  /// **'Next Level: Platinum at {pointsNeeded} pts'**
  String nextLevelPoints(int pointsNeeded);

  /// No description provided for @redeemRewards.
  ///
  /// In en, this message translates to:
  /// **'Redeem Rewards'**
  String get redeemRewards;

  /// No description provided for @rewardCost.
  ///
  /// In en, this message translates to:
  /// **'Cost: {cost} pts'**
  String rewardCost(int cost);

  /// No description provided for @personalization.
  ///
  /// In en, this message translates to:
  /// **'Personalization'**
  String get personalization;

  /// No description provided for @appLanguage.
  ///
  /// In en, this message translates to:
  /// **'App Language'**
  String get appLanguage;

  /// No description provided for @permissionsAndSecurity.
  ///
  /// In en, this message translates to:
  /// **'Permissions & Security'**
  String get permissionsAndSecurity;

  /// No description provided for @pushNotifications.
  ///
  /// In en, this message translates to:
  /// **'Push Notifications'**
  String get pushNotifications;

  /// No description provided for @biometricSecurityLock.
  ///
  /// In en, this message translates to:
  /// **'Biometric Security Lock'**
  String get biometricSecurityLock;

  /// No description provided for @aboutVoltLuxe.
  ///
  /// In en, this message translates to:
  /// **'About VoltLuxe'**
  String get aboutVoltLuxe;

  /// No description provided for @voltLuxeMarketplace.
  ///
  /// In en, this message translates to:
  /// **'VoltLuxe Marketplace'**
  String get voltLuxeMarketplace;

  /// No description provided for @appVersion.
  ///
  /// In en, this message translates to:
  /// **'Version 1.0.0 (Build 1)'**
  String get appVersion;

  /// No description provided for @aboutAppDescription.
  ///
  /// In en, this message translates to:
  /// **'VoltLuxe is a multi-store electronic marketplace where users can browse top laptops from verified stores, perform side-by-side spec comparisons, bookmark favorites, and complete secure shipping checkouts.'**
  String get aboutAppDescription;

  /// No description provided for @copyrightNotice.
  ///
  /// In en, this message translates to:
  /// **'© 2026 VoltLuxe Inc. All rights reserved.'**
  String get copyrightNotice;

  /// No description provided for @faqTitle.
  ///
  /// In en, this message translates to:
  /// **'Frequently Asked Questions'**
  String get faqTitle;

  /// No description provided for @faqQuestion1.
  ///
  /// In en, this message translates to:
  /// **'How does multi-store compare work?'**
  String get faqQuestion1;

  /// No description provided for @faqAnswer1.
  ///
  /// In en, this message translates to:
  /// **'You can select up to 3 laptops across any certified store by clicking the compare button on the product card. Navigate to the Compare page from the top action bar to inspect spec configurations side-by-side.'**
  String get faqAnswer1;

  /// No description provided for @faqQuestion2.
  ///
  /// In en, this message translates to:
  /// **'What does \"Certified Store\" mean?'**
  String get faqQuestion2;

  /// No description provided for @faqAnswer2.
  ///
  /// In en, this message translates to:
  /// **'Certified Stores are vetted third-party sellers verified by VoltLuxe. They provide official brand warranties, verified stock levels, and safe shipping escrows.'**
  String get faqAnswer2;

  /// No description provided for @faqQuestion3.
  ///
  /// In en, this message translates to:
  /// **'How can I apply a discount coupon?'**
  String get faqQuestion3;

  /// No description provided for @faqAnswer3.
  ///
  /// In en, this message translates to:
  /// **'In your shopping cart, type the promo code (e.g. VOLTLUXE20) and click Apply. The 20% discount will automatically adjust your subtotal totals.'**
  String get faqAnswer3;

  /// No description provided for @faqQuestion4.
  ///
  /// In en, this message translates to:
  /// **'What is your refund policy?'**
  String get faqQuestion4;

  /// No description provided for @faqAnswer4.
  ///
  /// In en, this message translates to:
  /// **'All electronic purchases are backed by a 14-day replacement warranty. If your hardware suffers from manufacturer issues, you can submit a support ticket via help@voltluxe.com.'**
  String get faqAnswer4;

  /// No description provided for @reviewSubmittedTitle.
  ///
  /// In en, this message translates to:
  /// **'Review Submitted!'**
  String get reviewSubmittedTitle;

  /// No description provided for @thankYouSharingExperience.
  ///
  /// In en, this message translates to:
  /// **'Thank you for sharing your experience. Your review helps others make better choices.'**
  String get thankYouSharingExperience;

  /// No description provided for @pointsEarnedValue.
  ///
  /// In en, this message translates to:
  /// **'+{points} Loyalty Points Earned!'**
  String pointsEarnedValue(int points);

  /// No description provided for @newLoyaltyBalance.
  ///
  /// In en, this message translates to:
  /// **'New balance: {balance} points'**
  String newLoyaltyBalance(int balance);

  /// No description provided for @doneButton.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get doneButton;

  /// No description provided for @pointsHistory.
  ///
  /// In en, this message translates to:
  /// **'Points History'**
  String get pointsHistory;

  /// No description provided for @checkoutDetails.
  ///
  /// In en, this message translates to:
  /// **'Checkout Details'**
  String get checkoutDetails;

  /// No description provided for @shippingInformation.
  ///
  /// In en, this message translates to:
  /// **'Shipping Information'**
  String get shippingInformation;

  /// No description provided for @deliveryAddress.
  ///
  /// In en, this message translates to:
  /// **'Delivery Address'**
  String get deliveryAddress;

  /// No description provided for @contactPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Contact Phone Number'**
  String get contactPhoneNumber;

  /// No description provided for @deliveryInstructionsOptional.
  ///
  /// In en, this message translates to:
  /// **'Delivery Instructions (Optional)'**
  String get deliveryInstructionsOptional;

  /// No description provided for @deliveryInstructionsHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Call before delivery, leave at door...'**
  String get deliveryInstructionsHint;

  /// No description provided for @itemDetailsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} item(s) in your order'**
  String itemDetailsCount(int count);

  /// No description provided for @quantityAndPrice.
  ///
  /// In en, this message translates to:
  /// **'Qty: {quantity} × {price}'**
  String quantityAndPrice(int quantity, String price);

  /// No description provided for @grandTotal.
  ///
  /// In en, this message translates to:
  /// **'Grand Total'**
  String get grandTotal;

  /// No description provided for @fillShippingDetailsError.
  ///
  /// In en, this message translates to:
  /// **'Please fill in your shipping details first'**
  String get fillShippingDetailsError;

  /// No description provided for @proceedToPayment.
  ///
  /// In en, this message translates to:
  /// **'Proceed to Payment'**
  String get proceedToPayment;

  /// No description provided for @deliveryStatus.
  ///
  /// In en, this message translates to:
  /// **'Delivery Status'**
  String get deliveryStatus;

  /// No description provided for @orderPlacedTitle.
  ///
  /// In en, this message translates to:
  /// **'Order Placed'**
  String get orderPlacedTitle;

  /// No description provided for @orderPlacedDescription.
  ///
  /// In en, this message translates to:
  /// **'Your order has been received and is being reviewed'**
  String get orderPlacedDescription;

  /// No description provided for @dispatchedTitle.
  ///
  /// In en, this message translates to:
  /// **'Dispatched'**
  String get dispatchedTitle;

  /// No description provided for @dispatchedDescription.
  ///
  /// In en, this message translates to:
  /// **'Your order is on its way'**
  String get dispatchedDescription;

  /// No description provided for @deliveredTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get deliveredTitle;

  /// No description provided for @deliveredDescription.
  ///
  /// In en, this message translates to:
  /// **'Your order has been delivered successfully'**
  String get deliveredDescription;

  /// No description provided for @orderRecap.
  ///
  /// In en, this message translates to:
  /// **'Order Recap'**
  String get orderRecap;

  /// No description provided for @writeReviewButton.
  ///
  /// In en, this message translates to:
  /// **'Write a Review'**
  String get writeReviewButton;

  /// No description provided for @editButton.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editButton;

  /// No description provided for @deleteReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Review'**
  String get deleteReviewTitle;

  /// No description provided for @deleteReviewConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this review? This action cannot be undone.'**
  String get deleteReviewConfirmation;

  /// No description provided for @cancelButton.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelButton;

  /// No description provided for @deleteButton.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteButton;

  /// No description provided for @destinationDetails.
  ///
  /// In en, this message translates to:
  /// **'Destination Details'**
  String get destinationDetails;

  /// No description provided for @billingSummary.
  ///
  /// In en, this message translates to:
  /// **'Billing Summary'**
  String get billingSummary;

  /// No description provided for @discountApplied.
  ///
  /// In en, this message translates to:
  /// **'Discount Applied'**
  String get discountApplied;

  /// No description provided for @totalAmountPaid.
  ///
  /// In en, this message translates to:
  /// **'Total Amount Paid'**
  String get totalAmountPaid;

  /// No description provided for @noOrdersFound.
  ///
  /// In en, this message translates to:
  /// **'No Orders Yet'**
  String get noOrdersFound;

  /// No description provided for @noOrdersDescription.
  ///
  /// In en, this message translates to:
  /// **'Start shopping from our marketplace to see your orders here.'**
  String get noOrdersDescription;

  /// No description provided for @itemsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String itemsCount(int count);

  /// No description provided for @errorMessage.
  ///
  /// In en, this message translates to:
  /// **'Error: {message}'**
  String errorMessage(String message);

  /// No description provided for @orderStatusDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get orderStatusDelivered;

  /// No description provided for @orderStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get orderStatusPending;

  /// No description provided for @orderStatusProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get orderStatusProcessing;

  /// No description provided for @orderStatusShipped.
  ///
  /// In en, this message translates to:
  /// **'Shipped'**
  String get orderStatusShipped;

  /// No description provided for @orderStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get orderStatusCancelled;

  /// No description provided for @simulatedPayment.
  ///
  /// In en, this message translates to:
  /// **'Simulated Payment'**
  String get simulatedPayment;

  /// No description provided for @creditCard.
  ///
  /// In en, this message translates to:
  /// **'Credit Card'**
  String get creditCard;

  /// No description provided for @googlePay.
  ///
  /// In en, this message translates to:
  /// **'Google Pay'**
  String get googlePay;

  /// No description provided for @payingAmount.
  ///
  /// In en, this message translates to:
  /// **'Paying Amount'**
  String get payingAmount;

  /// No description provided for @confirmPayment.
  ///
  /// In en, this message translates to:
  /// **'Confirm Payment'**
  String get confirmPayment;

  /// No description provided for @voltluxeCard.
  ///
  /// In en, this message translates to:
  /// **'VoltLuxe Card'**
  String get voltluxeCard;

  /// No description provided for @cardholder.
  ///
  /// In en, this message translates to:
  /// **'Cardholder'**
  String get cardholder;

  /// No description provided for @cardholderName.
  ///
  /// In en, this message translates to:
  /// **'Cardholder Name'**
  String get cardholderName;

  /// No description provided for @expires.
  ///
  /// In en, this message translates to:
  /// **'Expires'**
  String get expires;

  /// No description provided for @cardNumber.
  ///
  /// In en, this message translates to:
  /// **'Card Number'**
  String get cardNumber;

  /// No description provided for @expirationDate.
  ///
  /// In en, this message translates to:
  /// **'Expiration Date'**
  String get expirationDate;

  /// No description provided for @cvv.
  ///
  /// In en, this message translates to:
  /// **'CVV'**
  String get cvv;

  /// No description provided for @googlePayCheckoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Google Pay Checkout'**
  String get googlePayCheckoutTitle;

  /// No description provided for @googlePayCheckoutDescription.
  ///
  /// In en, this message translates to:
  /// **'Your Google Pay has been authenticated. Confirm payment to proceed.'**
  String get googlePayCheckoutDescription;

  /// No description provided for @orderPlacedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Order Placed Successfully! 🎉'**
  String get orderPlacedSuccessfully;

  /// No description provided for @orderTransactionCode.
  ///
  /// In en, this message translates to:
  /// **'Order Transaction Code: {code}'**
  String orderTransactionCode(String code);

  /// No description provided for @reviewUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Review updated successfully!'**
  String get reviewUpdatedSuccessfully;

  /// No description provided for @selectStarRating.
  ///
  /// In en, this message translates to:
  /// **'Please select a star rating'**
  String get selectStarRating;

  /// No description provided for @reviewDescriptionRequired.
  ///
  /// In en, this message translates to:
  /// **'Please write a review description'**
  String get reviewDescriptionRequired;

  /// No description provided for @editYourReview.
  ///
  /// In en, this message translates to:
  /// **'Edit Your Review'**
  String get editYourReview;

  /// No description provided for @writeAReview.
  ///
  /// In en, this message translates to:
  /// **'Write a Review'**
  String get writeAReview;

  /// No description provided for @yourRating.
  ///
  /// In en, this message translates to:
  /// **'Your Rating'**
  String get yourRating;

  /// No description provided for @reviewTitleOptional.
  ///
  /// In en, this message translates to:
  /// **'Review Title (Optional)'**
  String get reviewTitleOptional;

  /// No description provided for @summarizeYourExperience.
  ///
  /// In en, this message translates to:
  /// **'Summarize your experience in one line...'**
  String get summarizeYourExperience;

  /// No description provided for @yourReview.
  ///
  /// In en, this message translates to:
  /// **'Your Review'**
  String get yourReview;

  /// No description provided for @reviewPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Tell us about your experience with this laptop. What did you like? What could be better?'**
  String get reviewPlaceholder;

  /// No description provided for @addPhotosOptional.
  ///
  /// In en, this message translates to:
  /// **'Add Photos (Optional)'**
  String get addPhotosOptional;

  /// No description provided for @reviewOptions.
  ///
  /// In en, this message translates to:
  /// **'Review Options'**
  String get reviewOptions;

  /// No description provided for @postAnonymously.
  ///
  /// In en, this message translates to:
  /// **'Post Anonymously'**
  String get postAnonymously;

  /// No description provided for @postAnonymouslySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your name will appear as \"Anonymous User\"'**
  String get postAnonymouslySubtitle;

  /// No description provided for @reviewing.
  ///
  /// In en, this message translates to:
  /// **'Reviewing'**
  String get reviewing;

  /// No description provided for @loyaltyPointsEarned.
  ///
  /// In en, this message translates to:
  /// **'+{points} Loyalty Points'**
  String loyaltyPointsEarned(int points);

  /// No description provided for @tapStarToRate.
  ///
  /// In en, this message translates to:
  /// **'Tap a star to rate'**
  String get tapStarToRate;

  /// No description provided for @starRatingRequired.
  ///
  /// In en, this message translates to:
  /// **'Star rating is required'**
  String get starRatingRequired;

  /// No description provided for @ratingLabel1.
  ///
  /// In en, this message translates to:
  /// **'Poor'**
  String get ratingLabel1;

  /// No description provided for @ratingLabel2.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get ratingLabel2;

  /// No description provided for @ratingLabel3.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get ratingLabel3;

  /// No description provided for @ratingLabel4.
  ///
  /// In en, this message translates to:
  /// **'Very Good'**
  String get ratingLabel4;

  /// No description provided for @ratingLabel5.
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get ratingLabel5;

  /// No description provided for @addPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add Photo'**
  String get addPhoto;

  /// No description provided for @pendingReviews.
  ///
  /// In en, this message translates to:
  /// **'Pending Reviews'**
  String get pendingReviews;

  /// No description provided for @earnLoyaltyPointsIncentive.
  ///
  /// In en, this message translates to:
  /// **'Earn {points} pts per review'**
  String earnLoyaltyPointsIncentive(int points);

  /// No description provided for @orderedDate.
  ///
  /// In en, this message translates to:
  /// **'Ordered: {date}'**
  String orderedDate(String date);

  /// No description provided for @ptsPerReview.
  ///
  /// In en, this message translates to:
  /// **'{points} pts per review'**
  String ptsPerReview(int points);

  /// No description provided for @reviewReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'You have {count} item(s) to review!'**
  String reviewReminderTitle(int count);

  /// No description provided for @reviewReminderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Share your experience and earn 50 loyalty points per review'**
  String get reviewReminderSubtitle;

  /// No description provided for @moreItemsCount.
  ///
  /// In en, this message translates to:
  /// **'+{count} more items'**
  String moreItemsCount(int count);

  /// No description provided for @reviewNowButton.
  ///
  /// In en, this message translates to:
  /// **'Review Now'**
  String get reviewNowButton;

  /// No description provided for @maybeLaterButton.
  ///
  /// In en, this message translates to:
  /// **'Maybe Later'**
  String get maybeLaterButton;

  /// No description provided for @reviewDueInDays.
  ///
  /// In en, this message translates to:
  /// **'REVIEW DUE IN {days}D'**
  String reviewDueInDays(int days);

  /// No description provided for @noDataAvailable.
  ///
  /// In en, this message translates to:
  /// **'No data available'**
  String get noDataAvailable;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgain;

  /// No description provided for @noImagesInCategory.
  ///
  /// In en, this message translates to:
  /// **'No images found in this category'**
  String get noImagesInCategory;

  /// No description provided for @noDetailsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No details available for this product.'**
  String get noDetailsAvailable;

  /// No description provided for @startingStreaming.
  ///
  /// In en, this message translates to:
  /// **'Starting streaming from: {url} (API Prototype)'**
  String startingStreaming(String url);

  /// No description provided for @triggeredAction.
  ///
  /// In en, this message translates to:
  /// **'Triggered action: {action}'**
  String triggeredAction(String action);

  /// No description provided for @ratingPoor.
  ///
  /// In en, this message translates to:
  /// **'Poor — Not satisfied'**
  String get ratingPoor;

  /// No description provided for @ratingFair.
  ///
  /// In en, this message translates to:
  /// **'Fair — Below expectations'**
  String get ratingFair;

  /// No description provided for @ratingGood.
  ///
  /// In en, this message translates to:
  /// **'Good — Meets expectations'**
  String get ratingGood;

  /// No description provided for @ratingGreat.
  ///
  /// In en, this message translates to:
  /// **'Great — Above expectations'**
  String get ratingGreat;

  /// No description provided for @ratingExcellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent — Highly recommend!'**
  String get ratingExcellent;

  /// No description provided for @tapAStarToRate.
  ///
  /// In en, this message translates to:
  /// **'Tap a star to rate'**
  String get tapAStarToRate;

  /// No description provided for @adminDashboard.
  ///
  /// In en, this message translates to:
  /// **'Admin Dashboard'**
  String get adminDashboard;

  /// No description provided for @platformOverview.
  ///
  /// In en, this message translates to:
  /// **'Platform Overview'**
  String get platformOverview;

  /// No description provided for @todayRevenue.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Revenue'**
  String get todayRevenue;

  /// No description provided for @todayOrders.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Orders'**
  String get todayOrders;

  /// No description provided for @pendingRequest.
  ///
  /// In en, this message translates to:
  /// **'Pending Request'**
  String get pendingRequest;

  /// No description provided for @pendingSellers.
  ///
  /// In en, this message translates to:
  /// **'Pending Sellers ({count})'**
  String pendingSellers(int count);

  /// No description provided for @quickManagementActions.
  ///
  /// In en, this message translates to:
  /// **'Quick Management Actions'**
  String get quickManagementActions;

  /// No description provided for @recentActivities.
  ///
  /// In en, this message translates to:
  /// **'Recent Activities'**
  String get recentActivities;

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

  /// No description provided for @approve.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get approve;

  /// No description provided for @viewAllOrders.
  ///
  /// In en, this message translates to:
  /// **'View All Orders'**
  String get viewAllOrders;

  /// No description provided for @manageActiveSellers.
  ///
  /// In en, this message translates to:
  /// **'Manage Active Sellers'**
  String get manageActiveSellers;

  /// No description provided for @noRecentActivities.
  ///
  /// In en, this message translates to:
  /// **'No recent activities'**
  String get noRecentActivities;

  /// No description provided for @orderStatusTile.
  ///
  /// In en, this message translates to:
  /// **'Total: {total} | Status: {status}'**
  String orderStatusTile(String total, String status);

  /// No description provided for @orderStatusUpdated.
  ///
  /// In en, this message translates to:
  /// **'Order {id} status updated to {status}'**
  String orderStatusUpdated(String id, String status);

  /// No description provided for @setPending.
  ///
  /// In en, this message translates to:
  /// **'Set Pending'**
  String get setPending;

  /// No description provided for @setDispatched.
  ///
  /// In en, this message translates to:
  /// **'Set Dispatched'**
  String get setDispatched;

  /// No description provided for @setDelivered.
  ///
  /// In en, this message translates to:
  /// **'Set Delivered'**
  String get setDelivered;

  /// No description provided for @cancelOrder.
  ///
  /// In en, this message translates to:
  /// **'Cancel Order'**
  String get cancelOrder;

  /// No description provided for @orderManagement.
  ///
  /// In en, this message translates to:
  /// **'Order Management'**
  String get orderManagement;

  /// No description provided for @activeSellers.
  ///
  /// In en, this message translates to:
  /// **'Active Sellers'**
  String get activeSellers;

  /// No description provided for @statusActive.
  ///
  /// In en, this message translates to:
  /// **'Status: Active'**
  String get statusActive;

  /// No description provided for @sellerSuspended.
  ///
  /// In en, this message translates to:
  /// **'Seller {storeId} suspended'**
  String sellerSuspended(String storeId);

  /// No description provided for @suspend.
  ///
  /// In en, this message translates to:
  /// **'Suspend'**
  String get suspend;

  /// No description provided for @adminConsole.
  ///
  /// In en, this message translates to:
  /// **'Admin Console'**
  String get adminConsole;

  /// No description provided for @dashboardPanelComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Dashboard panel coming soon.'**
  String get dashboardPanelComingSoon;

  /// No description provided for @addHomepageSliderBanner.
  ///
  /// In en, this message translates to:
  /// **'Add Homepage Slider Banner'**
  String get addHomepageSliderBanner;

  /// No description provided for @subtitle.
  ///
  /// In en, this message translates to:
  /// **'Subtitle'**
  String get subtitle;

  /// No description provided for @imageLinkUnsplash.
  ///
  /// In en, this message translates to:
  /// **'Image Link (Unsplash)'**
  String get imageLinkUnsplash;

  /// No description provided for @actionTag.
  ///
  /// In en, this message translates to:
  /// **'Action Tag (e.g. Shop now)'**
  String get actionTag;

  /// No description provided for @homepageBannersManager.
  ///
  /// In en, this message translates to:
  /// **'Homepage Banners Manager'**
  String get homepageBannersManager;

  /// No description provided for @addSliderBanner.
  ///
  /// In en, this message translates to:
  /// **'Add Slider Banner'**
  String get addSliderBanner;

  /// No description provided for @addBanner.
  ///
  /// In en, this message translates to:
  /// **'Add Banner'**
  String get addBanner;

  /// No description provided for @categoriesManagement.
  ///
  /// In en, this message translates to:
  /// **'Categories Management'**
  String get categoriesManagement;

  /// No description provided for @egWorkstation.
  ///
  /// In en, this message translates to:
  /// **'e.g. Workstation'**
  String get egWorkstation;

  /// No description provided for @icon.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get icon;

  /// No description provided for @egComputer.
  ///
  /// In en, this message translates to:
  /// **'e.g. computer'**
  String get egComputer;

  /// No description provided for @iconAndProductsCount.
  ///
  /// In en, this message translates to:
  /// **'Icon: {iconName} | Products Count: {count}'**
  String iconAndProductsCount(String iconName, int count);

  /// No description provided for @brandsManagement.
  ///
  /// In en, this message translates to:
  /// **'Brands Management'**
  String get brandsManagement;

  /// No description provided for @brandName.
  ///
  /// In en, this message translates to:
  /// **'Brand Name'**
  String get brandName;

  /// No description provided for @egAcer.
  ///
  /// In en, this message translates to:
  /// **'e.g. Acer'**
  String get egAcer;

  /// No description provided for @logoUrl.
  ///
  /// In en, this message translates to:
  /// **'Logo URL'**
  String get logoUrl;

  /// No description provided for @optionalLogoLink.
  ///
  /// In en, this message translates to:
  /// **'Optional logo link'**
  String get optionalLogoLink;

  /// No description provided for @productsCount.
  ///
  /// In en, this message translates to:
  /// **'Products count: {count}'**
  String productsCount(int count);

  /// No description provided for @addCouponPromoCode.
  ///
  /// In en, this message translates to:
  /// **'Add Coupon Promo Code'**
  String get addCouponPromoCode;

  /// No description provided for @promoCodePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Promo Code (e.g. FLASH30)'**
  String get promoCodePlaceholder;

  /// No description provided for @discountValue.
  ///
  /// In en, this message translates to:
  /// **'Discount Value'**
  String get discountValue;

  /// No description provided for @couponType.
  ///
  /// In en, this message translates to:
  /// **'Type:'**
  String get couponType;

  /// No description provided for @percentage.
  ///
  /// In en, this message translates to:
  /// **'Percentage (%)'**
  String get percentage;

  /// No description provided for @fixedAmount.
  ///
  /// In en, this message translates to:
  /// **'Fixed Amount (\$)'**
  String get fixedAmount;

  /// No description provided for @generate.
  ///
  /// In en, this message translates to:
  /// **'Generate'**
  String get generate;

  /// No description provided for @marketplaceCouponsCodeManager.
  ///
  /// In en, this message translates to:
  /// **'Marketplace Coupons Code Manager'**
  String get marketplaceCouponsCodeManager;

  /// No description provided for @generateCoupon.
  ///
  /// In en, this message translates to:
  /// **'Generate Coupon'**
  String get generateCoupon;

  /// No description provided for @promoCode.
  ///
  /// In en, this message translates to:
  /// **'Promo Code'**
  String get promoCode;

  /// No description provided for @discount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get discount;

  /// No description provided for @couponTypeCol.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get couponTypeCol;

  /// No description provided for @statusCol.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get statusCol;

  /// No description provided for @expiryCol.
  ///
  /// In en, this message translates to:
  /// **'Expiry'**
  String get expiryCol;

  /// No description provided for @actionsCol.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get actionsCol;

  /// No description provided for @toggleStatus.
  ///
  /// In en, this message translates to:
  /// **'Toggle Status'**
  String get toggleStatus;

  /// No description provided for @forceExpire.
  ///
  /// In en, this message translates to:
  /// **'Force Expire'**
  String get forceExpire;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @customerReviewModeration.
  ///
  /// In en, this message translates to:
  /// **'Customer Review Moderation'**
  String get customerReviewModeration;

  /// No description provided for @laptopReview.
  ///
  /// In en, this message translates to:
  /// **'Laptop: {laptopName}'**
  String laptopReview(String laptopName);

  /// No description provided for @deletePermanently.
  ///
  /// In en, this message translates to:
  /// **'Delete Permanently'**
  String get deletePermanently;

  /// No description provided for @marketplaceAnalyticsReports.
  ///
  /// In en, this message translates to:
  /// **'Marketplace Analytics Reports'**
  String get marketplaceAnalyticsReports;

  /// No description provided for @simulatingExport.
  ///
  /// In en, this message translates to:
  /// **'Simulating export... PDF and Excel templates generated successfully.'**
  String get simulatingExport;

  /// No description provided for @exportAnalyticsToExcel.
  ///
  /// In en, this message translates to:
  /// **'Export Analytics to Excel'**
  String get exportAnalyticsToExcel;

  /// No description provided for @monthlyOrderCountAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Monthly Order Count Analytics'**
  String get monthlyOrderCountAnalytics;

  /// No description provided for @taxesAndEscrowConfiguration.
  ///
  /// In en, this message translates to:
  /// **'Taxes & Escrow Configuration'**
  String get taxesAndEscrowConfiguration;

  /// No description provided for @defaultTaxRate.
  ///
  /// In en, this message translates to:
  /// **'Default Tax Rate (e.g. 0.12)'**
  String get defaultTaxRate;

  /// No description provided for @marketplaceShippingFee.
  ///
  /// In en, this message translates to:
  /// **'Marketplace Shipping Fee (\$)'**
  String get marketplaceShippingFee;

  /// No description provided for @activePaymentChannels.
  ///
  /// In en, this message translates to:
  /// **'Active Payment Channels'**
  String get activePaymentChannels;

  /// No description provided for @platformConfigUpdated.
  ///
  /// In en, this message translates to:
  /// **'Platform configuration settings updated successfully.'**
  String get platformConfigUpdated;

  /// No description provided for @savePlatformSettings.
  ///
  /// In en, this message translates to:
  /// **'Save Platform Settings'**
  String get savePlatformSettings;

  /// No description provided for @orderManagementConsole.
  ///
  /// In en, this message translates to:
  /// **'Order Management Console'**
  String get orderManagementConsole;

  /// No description provided for @orderIdCol.
  ///
  /// In en, this message translates to:
  /// **'Order ID'**
  String get orderIdCol;

  /// No description provided for @dateCol.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get dateCol;

  /// No description provided for @paymentCol.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get paymentCol;

  /// No description provided for @totalCol.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get totalCol;

  /// No description provided for @changeStatusCol.
  ///
  /// In en, this message translates to:
  /// **'Change Status'**
  String get changeStatusCol;

  /// No description provided for @customerAccountsList.
  ///
  /// In en, this message translates to:
  /// **'Customer Accounts List'**
  String get customerAccountsList;

  /// No description provided for @avatarCol.
  ///
  /// In en, this message translates to:
  /// **'Avatar'**
  String get avatarCol;

  /// No description provided for @fullNameCol.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullNameCol;

  /// No description provided for @emailAddressCol.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailAddressCol;

  /// No description provided for @phoneCol.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phoneCol;

  /// No description provided for @sendBroadcastAnnouncement.
  ///
  /// In en, this message translates to:
  /// **'Send Broadcast Announcement'**
  String get sendBroadcastAnnouncement;

  /// No description provided for @subjectTitle.
  ///
  /// In en, this message translates to:
  /// **'Subject Title'**
  String get subjectTitle;

  /// No description provided for @messageBody.
  ///
  /// In en, this message translates to:
  /// **'Message Body'**
  String get messageBody;

  /// No description provided for @audience.
  ///
  /// In en, this message translates to:
  /// **'Audience:'**
  String get audience;

  /// No description provided for @allUsers.
  ///
  /// In en, this message translates to:
  /// **'All Users'**
  String get allUsers;

  /// No description provided for @sellersOnly.
  ///
  /// In en, this message translates to:
  /// **'Sellers Only'**
  String get sellersOnly;

  /// No description provided for @sendBroadcast.
  ///
  /// In en, this message translates to:
  /// **'Send Broadcast'**
  String get sendBroadcast;

  /// No description provided for @revenueAnalyticsTrend.
  ///
  /// In en, this message translates to:
  /// **'Revenue Analytics Trend'**
  String get revenueAnalyticsTrend;

  /// No description provided for @topLaptopsSalesShare.
  ///
  /// In en, this message translates to:
  /// **'Top Laptops Sales Share'**
  String get topLaptopsSalesShare;

  /// No description provided for @editPriceTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Price: {name}'**
  String editPriceTitle(String name);

  /// No description provided for @priceLabel.
  ///
  /// In en, this message translates to:
  /// **'Price (\$)'**
  String get priceLabel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @laptopModelName.
  ///
  /// In en, this message translates to:
  /// **'Laptop Model Name'**
  String get laptopModelName;

  /// No description provided for @store.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get store;

  /// No description provided for @stock.
  ///
  /// In en, this message translates to:
  /// **'Stock'**
  String get stock;

  /// No description provided for @featureHotDeal.
  ///
  /// In en, this message translates to:
  /// **'Feature / Hot Deal'**
  String get featureHotDeal;

  /// No description provided for @adjustPrice.
  ///
  /// In en, this message translates to:
  /// **'Adjust Price'**
  String get adjustPrice;

  /// No description provided for @deleteProduct.
  ///
  /// In en, this message translates to:
  /// **'Delete Product'**
  String get deleteProduct;

  /// No description provided for @registerNewSellerStore.
  ///
  /// In en, this message translates to:
  /// **'Register New Seller Store'**
  String get registerNewSellerStore;

  /// No description provided for @storeName.
  ///
  /// In en, this message translates to:
  /// **'Store Name'**
  String get storeName;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @addStore.
  ///
  /// In en, this message translates to:
  /// **'Add Store'**
  String get addStore;

  /// No description provided for @pendingRegistrationRequests.
  ///
  /// In en, this message translates to:
  /// **'Pending Registration Requests'**
  String get pendingRegistrationRequests;

  /// No description provided for @activeSellersAndStorefronts.
  ///
  /// In en, this message translates to:
  /// **'Active Sellers & Storefronts'**
  String get activeSellersAndStorefronts;

  /// No description provided for @addNewSeller.
  ///
  /// In en, this message translates to:
  /// **'Add New Seller'**
  String get addNewSeller;

  /// No description provided for @statusActiveSeller.
  ///
  /// In en, this message translates to:
  /// **'Status: Active Seller | Verified Marketplace Store'**
  String get statusActiveSeller;

  /// No description provided for @suspendStore.
  ///
  /// In en, this message translates to:
  /// **'Suspend Store'**
  String get suspendStore;

  /// No description provided for @lowStockItems.
  ///
  /// In en, this message translates to:
  /// **'Low Stock Items'**
  String get lowStockItems;

  /// No description provided for @noOrdersWaiting.
  ///
  /// In en, this message translates to:
  /// **'No orders waiting for dispatch'**
  String get noOrdersWaiting;

  /// No description provided for @addressDetails.
  ///
  /// In en, this message translates to:
  /// **'Address: {address}'**
  String addressDetails(String address);

  /// No description provided for @acceptAndDispatch.
  ///
  /// In en, this message translates to:
  /// **'Accept & Dispatch'**
  String get acceptAndDispatch;

  /// No description provided for @allProductsWellStocked.
  ///
  /// In en, this message translates to:
  /// **'All products are well stocked'**
  String get allProductsWellStocked;

  /// No description provided for @stockCountRemaining.
  ///
  /// In en, this message translates to:
  /// **'Stock count: {count} units remaining'**
  String stockCountRemaining(int count);

  /// No description provided for @noProductReviewsYet.
  ///
  /// In en, this message translates to:
  /// **'No product reviews yet'**
  String get noProductReviewsYet;

  /// No description provided for @reply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get reply;

  /// No description provided for @quickStockUpdate.
  ///
  /// In en, this message translates to:
  /// **'Quick Stock Update: {name}'**
  String quickStockUpdate(String name);

  /// No description provided for @physicalStockCount.
  ///
  /// In en, this message translates to:
  /// **'Physical Stock Count'**
  String get physicalStockCount;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @writeReviewReply.
  ///
  /// In en, this message translates to:
  /// **'Write Review Reply'**
  String get writeReviewReply;

  /// No description provided for @storeResponseMessage.
  ///
  /// In en, this message translates to:
  /// **'Store Response Message'**
  String get storeResponseMessage;

  /// No description provided for @thankYouFeedback.
  ///
  /// In en, this message translates to:
  /// **'Thank you for your feedback!'**
  String get thankYouFeedback;

  /// No description provided for @submitReply.
  ///
  /// In en, this message translates to:
  /// **'Submit Reply'**
  String get submitReply;

  /// No description provided for @storeInventoryCatalog.
  ///
  /// In en, this message translates to:
  /// **'Store Inventory Catalog'**
  String get storeInventoryCatalog;

  /// No description provided for @addProductToStore.
  ///
  /// In en, this message translates to:
  /// **'Add Product to Store'**
  String get addProductToStore;

  /// No description provided for @editDetails.
  ///
  /// In en, this message translates to:
  /// **'Edit Details'**
  String get editDetails;

  /// No description provided for @updateStock.
  ///
  /// In en, this message translates to:
  /// **'Update Stock'**
  String get updateStock;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @customerOrderManagement.
  ///
  /// In en, this message translates to:
  /// **'Customer Order Management'**
  String get customerOrderManagement;

  /// No description provided for @method.
  ///
  /// In en, this message translates to:
  /// **'Method'**
  String get method;

  /// No description provided for @acceptOrder.
  ///
  /// In en, this message translates to:
  /// **'Accept Order'**
  String get acceptOrder;

  /// No description provided for @rejectOrder.
  ///
  /// In en, this message translates to:
  /// **'Reject Order'**
  String get rejectOrder;

  /// No description provided for @markDelivered.
  ///
  /// In en, this message translates to:
  /// **'Mark Delivered'**
  String get markDelivered;

  /// No description provided for @printInvoice.
  ///
  /// In en, this message translates to:
  /// **'Print Invoice'**
  String get printInvoice;

  /// No description provided for @customerProductReviews.
  ///
  /// In en, this message translates to:
  /// **'Customer Product Reviews'**
  String get customerProductReviews;

  /// No description provided for @productReview.
  ///
  /// In en, this message translates to:
  /// **'Product: {name}'**
  String productReview(String name);

  /// No description provided for @myStoreResponse.
  ///
  /// In en, this message translates to:
  /// **'My Store Response:'**
  String get myStoreResponse;

  /// No description provided for @respondToReview.
  ///
  /// In en, this message translates to:
  /// **'Respond to Review'**
  String get respondToReview;

  /// No description provided for @discountsFlashSalesManager.
  ///
  /// In en, this message translates to:
  /// **'Discounts & Flash Sales Manager'**
  String get discountsFlashSalesManager;

  /// No description provided for @createStoreCoupon.
  ///
  /// In en, this message translates to:
  /// **'Create Store Coupon'**
  String get createStoreCoupon;

  /// No description provided for @couponCode.
  ///
  /// In en, this message translates to:
  /// **'Coupon Code'**
  String get couponCode;

  /// No description provided for @storefrontProfileSettings.
  ///
  /// In en, this message translates to:
  /// **'Storefront Profile Settings'**
  String get storefrontProfileSettings;

  /// No description provided for @contactInformation.
  ///
  /// In en, this message translates to:
  /// **'Contact Information'**
  String get contactInformation;

  /// No description provided for @storeEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Store Email Address'**
  String get storeEmailAddress;

  /// No description provided for @storeSupportPhone.
  ///
  /// In en, this message translates to:
  /// **'Store Support Phone'**
  String get storeSupportPhone;

  /// No description provided for @operationShippingSettings.
  ///
  /// In en, this message translates to:
  /// **'Operation & Shipping Settings'**
  String get operationShippingSettings;

  /// No description provided for @operatingWorkingHours.
  ///
  /// In en, this message translates to:
  /// **'Operating Working Hours (e.g. 09:00 - 18:00)'**
  String get operatingWorkingHours;

  /// No description provided for @storeCourierShippingFee.
  ///
  /// In en, this message translates to:
  /// **'Store Specific Courier Shipping Fee (\$)'**
  String get storeCourierShippingFee;

  /// No description provided for @coverVisuals.
  ///
  /// In en, this message translates to:
  /// **'Cover Visuals'**
  String get coverVisuals;

  /// No description provided for @coverImageUrlLink.
  ///
  /// In en, this message translates to:
  /// **'Cover Image URL link'**
  String get coverImageUrlLink;

  /// No description provided for @storeProfileSettingsUpdated.
  ///
  /// In en, this message translates to:
  /// **'Store Profile configuration settings updated successfully.'**
  String get storeProfileSettingsUpdated;

  /// No description provided for @saveStoreSettings.
  ///
  /// In en, this message translates to:
  /// **'Save Store Settings'**
  String get saveStoreSettings;

  /// No description provided for @addLaptopToStoreCatalog.
  ///
  /// In en, this message translates to:
  /// **'Add Laptop to Store Catalog'**
  String get addLaptopToStoreCatalog;

  /// No description provided for @retailPrice.
  ///
  /// In en, this message translates to:
  /// **'Retail Price (\$)'**
  String get retailPrice;

  /// No description provided for @initialInventoryStock.
  ///
  /// In en, this message translates to:
  /// **'Initial Inventory Stock'**
  String get initialInventoryStock;

  /// No description provided for @mainProductImageLink.
  ///
  /// In en, this message translates to:
  /// **'Main Product Image Link'**
  String get mainProductImageLink;

  /// No description provided for @processorCpuSpec.
  ///
  /// In en, this message translates to:
  /// **'Processor (CPU) Spec'**
  String get processorCpuSpec;

  /// No description provided for @ramConfiguration.
  ///
  /// In en, this message translates to:
  /// **'RAM configuration'**
  String get ramConfiguration;

  /// No description provided for @storageConfiguration.
  ///
  /// In en, this message translates to:
  /// **'Storage configuration'**
  String get storageConfiguration;

  /// No description provided for @addProduct.
  ///
  /// In en, this message translates to:
  /// **'Add Product'**
  String get addProduct;

  /// No description provided for @editDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit details: {name}'**
  String editDetailsTitle(String name);

  /// No description provided for @inventoryStock.
  ///
  /// In en, this message translates to:
  /// **'Inventory Stock'**
  String get inventoryStock;

  /// No description provided for @saveDetails.
  ///
  /// In en, this message translates to:
  /// **'Save Details'**
  String get saveDetails;

  /// No description provided for @adjustStockTitle.
  ///
  /// In en, this message translates to:
  /// **'Adjust Stock: {name}'**
  String adjustStockTitle(String name);

  /// No description provided for @availableUnitsCount.
  ///
  /// In en, this message translates to:
  /// **'Available Units Count'**
  String get availableUnitsCount;

  /// No description provided for @invoiceDetails.
  ///
  /// In en, this message translates to:
  /// **'Invoice details'**
  String get invoiceDetails;

  /// No description provided for @invoiceDate.
  ///
  /// In en, this message translates to:
  /// **'Date: {date}'**
  String invoiceDate(String date);

  /// No description provided for @invoiceShipTo.
  ///
  /// In en, this message translates to:
  /// **'Ship to: {address}'**
  String invoiceShipTo(String address);

  /// No description provided for @invoicePayment.
  ///
  /// In en, this message translates to:
  /// **'Payment: {method}'**
  String invoicePayment(String method);

  /// No description provided for @storeItems.
  ///
  /// In en, this message translates to:
  /// **'Store Items:'**
  String get storeItems;

  /// No description provided for @invoiceSubtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal:'**
  String get invoiceSubtotal;

  /// No description provided for @invoiceCourierShipping.
  ///
  /// In en, this message translates to:
  /// **'Courier Shipping:'**
  String get invoiceCourierShipping;

  /// No description provided for @invoiceTotal.
  ///
  /// In en, this message translates to:
  /// **'Invoice Total:'**
  String get invoiceTotal;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @simulatingPrintLayout.
  ///
  /// In en, this message translates to:
  /// **'Simulating print layout... Document sent to printer queue.'**
  String get simulatingPrintLayout;

  /// No description provided for @printReceipt.
  ///
  /// In en, this message translates to:
  /// **'Print Receipt'**
  String get printReceipt;

  /// No description provided for @submitResponseToCustomerReview.
  ///
  /// In en, this message translates to:
  /// **'Submit Response to Customer Review'**
  String get submitResponseToCustomerReview;

  /// No description provided for @responseBodyText.
  ///
  /// In en, this message translates to:
  /// **'Response Body text'**
  String get responseBodyText;

  /// No description provided for @postReply.
  ///
  /// In en, this message translates to:
  /// **'Post Reply'**
  String get postReply;

  /// No description provided for @createStoreCouponDiscount.
  ///
  /// In en, this message translates to:
  /// **'Create Store Coupon Discount'**
  String get createStoreCouponDiscount;

  /// No description provided for @couponPromoCodePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Coupon Promo Code (e.g. SAVE15)'**
  String get couponPromoCodePlaceholder;

  /// No description provided for @discountPercentage.
  ///
  /// In en, this message translates to:
  /// **'Discount Percentage (%)'**
  String get discountPercentage;

  /// No description provided for @createPromotion.
  ///
  /// In en, this message translates to:
  /// **'Create Promotion'**
  String get createPromotion;

  /// No description provided for @dashboardOverview.
  ///
  /// In en, this message translates to:
  /// **'Dashboard Overview'**
  String get dashboardOverview;

  /// No description provided for @sellerManagement.
  ///
  /// In en, this message translates to:
  /// **'Seller Management'**
  String get sellerManagement;

  /// No description provided for @productManagement.
  ///
  /// In en, this message translates to:
  /// **'Product Management'**
  String get productManagement;

  /// No description provided for @categoryAndBrand.
  ///
  /// In en, this message translates to:
  /// **'Category & Brand'**
  String get categoryAndBrand;

  /// No description provided for @bannersSlider.
  ///
  /// In en, this message translates to:
  /// **'Banners Slider'**
  String get bannersSlider;

  /// No description provided for @couponCodeManager.
  ///
  /// In en, this message translates to:
  /// **'Coupon Code Manager'**
  String get couponCodeManager;

  /// No description provided for @orderManager.
  ///
  /// In en, this message translates to:
  /// **'Order Manager'**
  String get orderManager;

  /// No description provided for @customerAccounts.
  ///
  /// In en, this message translates to:
  /// **'Customer Accounts'**
  String get customerAccounts;

  /// No description provided for @reviewModeration.
  ///
  /// In en, this message translates to:
  /// **'Review Moderation'**
  String get reviewModeration;

  /// No description provided for @financialReports.
  ///
  /// In en, this message translates to:
  /// **'Financial Reports'**
  String get financialReports;

  /// No description provided for @platformSettings.
  ///
  /// In en, this message translates to:
  /// **'Platform Settings'**
  String get platformSettings;

  /// No description provided for @totalRevenue.
  ///
  /// In en, this message translates to:
  /// **'Total Revenue'**
  String get totalRevenue;

  /// No description provided for @monthlyRevenue.
  ///
  /// In en, this message translates to:
  /// **'Monthly Revenue'**
  String get monthlyRevenue;

  /// No description provided for @todaySales.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Sales'**
  String get todaySales;

  /// No description provided for @totalOrders.
  ///
  /// In en, this message translates to:
  /// **'Total Orders'**
  String get totalOrders;

  /// No description provided for @completedOrders.
  ///
  /// In en, this message translates to:
  /// **'Completed Orders'**
  String get completedOrders;

  /// No description provided for @cancelledOrders.
  ///
  /// In en, this message translates to:
  /// **'Cancelled Orders'**
  String get cancelledOrders;

  /// No description provided for @activeCustomers.
  ///
  /// In en, this message translates to:
  /// **'Active Customers'**
  String get activeCustomers;

  /// No description provided for @totalProductsCatalog.
  ///
  /// In en, this message translates to:
  /// **'Total Products Catalog'**
  String get totalProductsCatalog;

  /// No description provided for @outOfStockProducts.
  ///
  /// In en, this message translates to:
  /// **'Out of Stock Products'**
  String get outOfStockProducts;

  /// No description provided for @platformStatistics.
  ///
  /// In en, this message translates to:
  /// **'Platform Statistics'**
  String get platformStatistics;

  /// No description provided for @platformStatisticsSub.
  ///
  /// In en, this message translates to:
  /// **'Real-time overview of the VoltLuxe marketplace ecosystem.'**
  String get platformStatisticsSub;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// No description provided for @expired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get expired;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @inactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get inactive;

  /// No description provided for @activate.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get activate;

  /// No description provided for @block.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get block;

  /// No description provided for @blocked.
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get blocked;

  /// No description provided for @unhide.
  ///
  /// In en, this message translates to:
  /// **'Unhide'**
  String get unhide;

  /// No description provided for @hideReview.
  ///
  /// In en, this message translates to:
  /// **'Hide Review'**
  String get hideReview;

  /// No description provided for @dismissReport.
  ///
  /// In en, this message translates to:
  /// **'Dismiss Report'**
  String get dismissReport;

  /// No description provided for @flagReport.
  ///
  /// In en, this message translates to:
  /// **'Flag/Report'**
  String get flagReport;

  /// No description provided for @reportSummary.
  ///
  /// In en, this message translates to:
  /// **'Ready-for-export report templates: \n• Revenue Report (aggregated sales volume, tax collections, store revenues share)\n• Sellers Performance Summary (rating scores, active product counts, orders counts)\n• Product Catalog Statistics (average price, stock level warnings, hot deals click-through)\n• Customer History Log (purchase totals, loyalty points stats, registration growth)'**
  String get reportSummary;

  /// Label for Laptop with name parameter
  ///
  /// In en, this message translates to:
  /// **'Laptop: {name}'**
  String laptopLabel(String name);

  /// No description provided for @storePortal.
  ///
  /// In en, this message translates to:
  /// **'{storeName} Portal'**
  String storePortal(String storeName);

  /// No description provided for @storeStatsSummary.
  ///
  /// In en, this message translates to:
  /// **'Store Stats Summary'**
  String get storeStatsSummary;

  /// No description provided for @reviewsCountLabel.
  ///
  /// In en, this message translates to:
  /// **'({count} reviews)'**
  String reviewsCountLabel(int count);

  /// No description provided for @totalSalesRevenue.
  ///
  /// In en, this message translates to:
  /// **'Total Sales Revenue'**
  String get totalSalesRevenue;

  /// No description provided for @orderDispatchQueue.
  ///
  /// In en, this message translates to:
  /// **'Order Dispatch Queue'**
  String get orderDispatchQueue;

  /// No description provided for @inventoryAlerts.
  ///
  /// In en, this message translates to:
  /// **'Inventory Alerts'**
  String get inventoryAlerts;

  /// No description provided for @customerReviewsFeed.
  ///
  /// In en, this message translates to:
  /// **'Customer Reviews Feed'**
  String get customerReviewsFeed;

  /// No description provided for @storeReply.
  ///
  /// In en, this message translates to:
  /// **'Store Reply: {reply}'**
  String storeReply(String reply);

  /// No description provided for @replyButton.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get replyButton;

  /// No description provided for @storeOverview.
  ///
  /// In en, this message translates to:
  /// **'Store Overview'**
  String get storeOverview;

  /// No description provided for @myInventoryCatalog.
  ///
  /// In en, this message translates to:
  /// **'My Inventory Catalog'**
  String get myInventoryCatalog;

  /// No description provided for @ordersAndInvoices.
  ///
  /// In en, this message translates to:
  /// **'Orders & Invoices'**
  String get ordersAndInvoices;

  /// No description provided for @reviewsFeed.
  ///
  /// In en, this message translates to:
  /// **'Reviews Feed'**
  String get reviewsFeed;

  /// No description provided for @promotionsManager.
  ///
  /// In en, this message translates to:
  /// **'Promotions Manager'**
  String get promotionsManager;

  /// No description provided for @storeSettingsTab.
  ///
  /// In en, this message translates to:
  /// **'Store Settings'**
  String get storeSettingsTab;

  /// No description provided for @verifiedStore.
  ///
  /// In en, this message translates to:
  /// **'Verified Store'**
  String get verifiedStore;

  /// No description provided for @panelComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Panel implementation coming soon.'**
  String get panelComingSoon;

  /// No description provided for @storeAnalytics.
  ///
  /// In en, this message translates to:
  /// **'{storeName} Analytics'**
  String storeAnalytics(String storeName);

  /// No description provided for @monitorStoreStatsSub.
  ///
  /// In en, this message translates to:
  /// **'Monitor store sales volumes, customer ratings, and inventory warning levels.'**
  String get monitorStoreStatsSub;

  /// No description provided for @storeRating.
  ///
  /// In en, this message translates to:
  /// **'Store Rating'**
  String get storeRating;

  /// No description provided for @verifiedReviewsLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} verified reviews'**
  String verifiedReviewsLabel(int count);

  /// No description provided for @lowStockAlerts.
  ///
  /// In en, this message translates to:
  /// **'Low Stock Alerts'**
  String get lowStockAlerts;

  /// No description provided for @lowStockSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Items < 3 units in stock'**
  String get lowStockSubtitle;

  /// No description provided for @monthlySalesRevenueGraph.
  ///
  /// In en, this message translates to:
  /// **'Monthly Sales Revenue Graph'**
  String get monthlySalesRevenueGraph;

  /// No description provided for @orderStatusSplits.
  ///
  /// In en, this message translates to:
  /// **'Order Status Splits'**
  String get orderStatusSplits;

  /// No description provided for @outOfStock.
  ///
  /// In en, this message translates to:
  /// **'Out of Stock'**
  String get outOfStock;

  /// No description provided for @lowStock.
  ///
  /// In en, this message translates to:
  /// **'Low Stock'**
  String get lowStock;

  /// No description provided for @inStock.
  ///
  /// In en, this message translates to:
  /// **'In Stock'**
  String get inStock;

  /// No description provided for @pendingOrders.
  ///
  /// In en, this message translates to:
  /// **'Pending Orders'**
  String get pendingOrders;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
