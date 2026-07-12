// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'VoltLuxe';

  @override
  String get onboardingTitle1 => 'Certified Multi-Store Catalog';

  @override
  String get onboardingSubtitle1 =>
      'Browse premium laptops from certified global sellers and top electronics brands all in one platform.';

  @override
  String get onboardingTitle2 => 'Side-By-Side Comparisons';

  @override
  String get onboardingSubtitle2 =>
      'Compare CPU, GPU, RAM, screen configurations, and pricing options side-by-side across various stores.';

  @override
  String get onboardingTitle3 => 'Secure Transaction Checkout';

  @override
  String get onboardingSubtitle3 =>
      'Experience zero-risk escrow transactions, fast courier shipping tracking, and official brand warranties.';

  @override
  String get getStarted => 'Get Started';

  @override
  String get next => 'Next';

  @override
  String get skip => 'Skip';

  @override
  String get login => 'Login';

  @override
  String get register => 'Register';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get name => 'Full Name';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get dontHaveAccount => 'Don\'t have an account? Sign Up';

  @override
  String get alreadyHaveAccount => 'Already have an account? Sign In';

  @override
  String get forgotPassword => 'Forgot Password?';

  @override
  String get forgotPasswordTitle => 'Reset Password';

  @override
  String get forgotPasswordSubtitle =>
      'Enter your email to receive a password reset link.';

  @override
  String get resetPassword => 'Reset Password';

  @override
  String get home => 'Home';

  @override
  String get categories => 'Categories';

  @override
  String get brands => 'Brands';

  @override
  String get stores => 'Stores';

  @override
  String get wishlist => 'Wishlist';

  @override
  String get cart => 'Cart';

  @override
  String get profile => 'Profile';

  @override
  String get searchPlaceholder => 'Search laptops, brands, or stores...';

  @override
  String get viewAll => 'View All';

  @override
  String get hotDeals => 'Hot Deals';

  @override
  String get featuredStores => 'Featured Stores';

  @override
  String get rating => 'Rating';

  @override
  String get compare => 'Compare';

  @override
  String get addToCart => 'Add to Cart';

  @override
  String get addedToCart => 'Added to Cart';

  @override
  String get specs => 'Specifications';

  @override
  String get description => 'Description';

  @override
  String get buyNow => 'Buy Now';

  @override
  String get reviews => 'Reviews';

  @override
  String get compareProducts => 'Compare Products';

  @override
  String get filter => 'Filter';

  @override
  String get sort => 'Sort';

  @override
  String get priceRange => 'Price Range';

  @override
  String get applyFilters => 'Apply Filters';

  @override
  String get resetFilters => 'Reset';

  @override
  String get checkout => 'Checkout';

  @override
  String get paymentMethod => 'Payment Method';

  @override
  String get total => 'Total';

  @override
  String get placeOrder => 'Place Order';

  @override
  String get orderSuccess => 'Order Placed Successfully';

  @override
  String get trackOrder => 'Track Order';

  @override
  String get emptyCart => 'Your cart is empty';

  @override
  String get subtotal => 'Subtotal';

  @override
  String get shipping => 'Shipping';

  @override
  String get settings => 'Settings';

  @override
  String get themeMode => 'Theme Mode';

  @override
  String get lightMode => 'Light Mode';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get arabic => 'Arabic';

  @override
  String get notifications => 'Notifications';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get security => 'Security';

  @override
  String get aboutApp => 'About App';

  @override
  String get helpCenter => 'Help Center';

  @override
  String get orderHistory => 'Order History';

  @override
  String get orderDetails => 'Order Details';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get editProfile => 'Edit Profile';

  @override
  String get logout => 'Logout';

  @override
  String get emptyWishlist => 'Your wishlist is empty';

  @override
  String get searchLaptops => 'Search Laptops';

  @override
  String get compareLaptops => 'Compare Laptops';

  @override
  String get noLaptopsToCompare => 'Add laptops to compare side-by-side';

  @override
  String welcomeUser(String name) {
    return 'Welcome, $name!';
  }

  @override
  String get whatWouldYouLikeToBuy => 'What would you like to buy today?';

  @override
  String get allLaptops => 'All Laptops';

  @override
  String get shopByBrands => 'Shop By Brands';

  @override
  String get recommendedLaptops => 'Recommended Laptops';

  @override
  String errorMsg(String message) {
    return 'Error: $message';
  }

  @override
  String get noLaptopsFound => 'No Laptops Found';

  @override
  String get noLaptopsFoundDesc =>
      'We could not find any laptops matching your specifications or search criteria.';

  @override
  String get filterLaptops => 'Filter Laptops';

  @override
  String get resetAll => 'Reset All';

  @override
  String get sortBy => 'Sort By';

  @override
  String get priceLowToHigh => 'Price: Low to High';

  @override
  String get priceHighToLow => 'Price: High to Low';

  @override
  String get selectCategory => 'Select Category';

  @override
  String get selectBrand => 'Select Brand';

  @override
  String systemsListed(int count) {
    return '$count systems listed';
  }

  @override
  String get products => 'Products';

  @override
  String get laptopsOnSale => 'Laptops on Sale';

  @override
  String get noLaptopsFromStore =>
      'No laptops listed currently from this store.';

  @override
  String get notifyMeWhenAvailable => 'Notify Me When Available';

  @override
  String notifyMeDesc(String laptopName) {
    return 'We will email you immediately when \"$laptopName\" is back in stock.';
  }

  @override
  String subscribedStockUpdates(String email) {
    return 'Successfully subscribed for stock updates at $email!';
  }

  @override
  String get subscribe => 'Subscribe';

  @override
  String get overview => 'Overview';

  @override
  String featurePerformance(String processor) {
    return '⚡ High-Performance Computing: Equipped with the high-end $processor.';
  }

  @override
  String featureDisplay(String display) {
    return '🖼️ Immersive Visuals: Stunning Display utilizing $display.';
  }

  @override
  String featureSpeed(String storage, String memory) {
    return '🚀 Lightning-Fast Speeds: Fitted with $storage storage and $memory for zero multitasking lags.';
  }

  @override
  String featureWeight(String weight) {
    return '🔋 Durable & Compact: Perfect travel companion weighing only $weight.';
  }

  @override
  String get processorFallback => 'Processor';

  @override
  String get screenResolutionFallback => 'screen resolution';

  @override
  String get ssdFallback => 'high-speed SSD';

  @override
  String get memoryFallback => 'memory';

  @override
  String get weightFallback => '1.9 kg';

  @override
  String get keyFeatures => 'Key Features';

  @override
  String get noWrittenReviewsYet => 'No Written Reviews Yet';

  @override
  String get beFirstToReview =>
      'Be the first to review this laptop upon purchase.';

  @override
  String writtenReviewsCount(int count) {
    return '$count written reviews';
  }

  @override
  String get userReviews => 'User Reviews';

  @override
  String get recentFirst => 'Recent first';

  @override
  String get highestFirst => 'Highest rating first';

  @override
  String get lowestFirst => 'Lowest rating first';

  @override
  String get verifiedPurchase => 'Verified Purchase';

  @override
  String helpfulWithCount(int count) {
    return 'Helpful ($count)';
  }

  @override
  String get relatedLaptops => 'Related Laptops';

  @override
  String get clearAll => 'Clear All';

  @override
  String get compareLaptopsDesc =>
      'Select up to 3 laptops from the catalog to compare technical specifications side-by-side.';

  @override
  String get browseLaptops => 'Browse Laptops';

  @override
  String get specProcessor => 'Processor';

  @override
  String get specMemory => 'Memory';

  @override
  String get specStorage => 'Storage';

  @override
  String get specGraphics => 'Graphics';

  @override
  String get specDisplay => 'Display';

  @override
  String get specWeight => 'Weight';

  @override
  String get specOS => 'Operating System';

  @override
  String get specWarranty => 'Warranty';

  @override
  String get aiShoppingAssistant => 'AI Shopping Assistant';

  @override
  String get chatInputPlaceholder => 'Ask about budget, gaming, specs...';

  @override
  String get suggestionCoding => 'Laptops for Coding & Programming';

  @override
  String get suggestionGaming => 'Best Gaming Laptops';

  @override
  String get suggestionBudget => 'Laptops under \$2000';

  @override
  String get suggestionCompare => 'Compare MacBook and Razer Blade';

  @override
  String get aiChatWelcome =>
      'Hello! I am your VoltLuxe AI Shopping Assistant. 💻\n\nI can help you find the perfect laptop based on your needs, compare models, analyze specs, or filter by budget. What are you looking for today?';

  @override
  String aiNoLaptopsUnderBudget(String budget, String price) {
    return 'I couldn\'t find any laptops in our database under $budget. The most affordable option we currently list is the *$price* laptop. Would you like me to recommend something close to your budget?';
  }

  @override
  String aiLaptopsUnderBudget(String budget, String matches) {
    return 'Here are the laptops currently in stock under $budget:\n\n$matches\n\nWould you like more details on any of these?';
  }

  @override
  String aiCodingRecommendation(String matches) {
    return 'For coding, programming, and professional business use, I highly recommend these models:\n\n$matches\n\nThese options offer excellent ergonomics, high reliability, and great battery runtime.';
  }

  @override
  String aiGamingRecommendation(String matches) {
    return 'Here are our top-performing gaming laptops equipped with dedicated cooling and elite graphics processors:\n\n$matches\n\nWhich games are you planning to play? I can help choose the right GPU tier.';
  }

  @override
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
  ) {
    return 'Let\'s compare the *$nameA* and the *$nameB*:\n\n| Spec | $brandA | $brandB |\n|---|---|---|\n| *Price* | $priceA | $priceB |\n| *Processor* | $procA | $procB |\n| *Graphics* | $gpuA | $gpuB |\n| *Display* | $dispA | $dispB |\n| *Weight* | $weightA | $weightB |\n\n*Verdict:* If you prioritize gaming performance and refresh rate, the *$nameB* dominates. If you prioritize compile speed, system efficiency, silent operation, and long battery life, the *$nameA* is superior.';
  }

  @override
  String aiSummary(
    String name,
    String category,
    String price,
    String specs,
    String store,
    int stock,
  ) {
    return 'Here is a quick summary of the *$name*:\n\n• *Category:* $category\n• *Price:* $price\n• *Specs:* $specs\n• *Store:* Available from $store ($stock left in stock).\n\nWould you like to view this product\'s full page or add it to your compare list?';
  }

  @override
  String get aiDefaultResponse =>
      'I can definitely help you with that! To give you the best recommendation, could you tell me:\n\n1. What is your absolute maximum budget?\n2. What will be the primary use case (gaming, coding, travel/business, or basic office work)?\n3. Do you have a preferred screen size or operating system (Windows vs. macOS)?';

  @override
  String get findNearbyStores => 'Find Nearby Stores';

  @override
  String get cannotOpenDirections => 'Could not open map directions.';

  @override
  String get partnerStoresNearYou => 'Partner Stores Near You';

  @override
  String ratingReviews(double rating, int count) {
    return '$rating ($count reviews)';
  }

  @override
  String openHours(String hours) {
    return 'Open: $hours';
  }

  @override
  String get viewStore => 'View Store';

  @override
  String get directions => 'Directions';

  @override
  String get favorites => 'Favorites';

  @override
  String get search => 'Search';

  @override
  String get aiAssistant => 'AI Assistant';

  @override
  String get nearbyStores => 'Nearby Stores';

  @override
  String get clear => 'Clear';

  @override
  String compareWithCount(int count) {
    return 'Compare ($count/3)';
  }

  @override
  String get certifiedPartnerSeller => 'Certified partner seller';

  @override
  String get welcomeToVoltLuxe => 'Welcome to VoltLuxe';

  @override
  String get signInSubtitle => 'Sign in to explore your perfect laptop';

  @override
  String get enterYourEmail => 'Enter your email';

  @override
  String get enterYourPassword => 'Enter your password';

  @override
  String get signIn => 'Sign In';

  @override
  String get signUp => 'Sign Up';

  @override
  String get createAccount => 'Create Account';

  @override
  String get signUpSubtitle =>
      'Start browsing laptops from global stores today';

  @override
  String get enterFullName => 'Enter your full name';

  @override
  String get createPassword => 'Create a password';

  @override
  String get reEnterPassword => 'Re-enter your password';

  @override
  String get forgotPasswordDescription =>
      'Enter your email address and we will send a 4-digit code to reset your password.';

  @override
  String get sendCode => 'Send Code';

  @override
  String get verificationCode => 'Verification Code';

  @override
  String sentCodeTo(String email) {
    return 'We have sent a 4-digit code to:\n$email';
  }

  @override
  String get verifyCode => 'Verify Code';

  @override
  String get newPassword => 'New Password';

  @override
  String get resetPasswordInstruction =>
      'Create a new password that contains letters, numbers, and symbols.';

  @override
  String get enterNewPassword => 'Enter new password';

  @override
  String get reEnterNewPassword => 'Re-enter your new password';

  @override
  String get updatePassword => 'Update Password';

  @override
  String get passwordUpdatedSuccessfully =>
      'Password updated successfully! Please sign in with your new password.';

  @override
  String get laptopMarketplaceSubtitle => 'Laptop Multi-Store Marketplace';

  @override
  String get start => 'Start';

  @override
  String photosAddedCount(int count) {
    return '$count photos added';
  }

  @override
  String get submitReview => 'Submit Review';

  @override
  String get updateReview => 'Update Review';

  @override
  String get shoppingCart => 'Shopping Cart';

  @override
  String get emptyCartDescription =>
      'Find premium laptops from multiple certified stores and add them here to proceed.';

  @override
  String get browseMarketplace => 'Browse Marketplace';

  @override
  String get enterCouponPlaceholder => 'Enter Coupon (VOLTLUXE20)';

  @override
  String get applied => 'Applied';

  @override
  String get apply => 'Apply';

  @override
  String get orderSummary => 'Order Summary';

  @override
  String get totalAmount => 'Total Amount';

  @override
  String get itemRemovedFromCart => 'Item removed from cart';

  @override
  String get shippingFee => 'Shipping Fee';

  @override
  String get couponDiscount => 'Coupon Discount (20%)';

  @override
  String get free => 'FREE';

  @override
  String get shareYourWishlist => 'Share Your Wishlist';

  @override
  String get shareWishlistDescription =>
      'Generate a shareable link of your favorite laptops to send to your friends.';

  @override
  String get linkCopied => 'Link copied to clipboard!';

  @override
  String get shareEmail => 'Email';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get twitter => 'Twitter';

  @override
  String get emailShareSubject => 'My VoltLuxe Laptop Wishlist';

  @override
  String get emailShareBody =>
      'Hey, check out these amazing laptops I saved on VoltLuxe:\n\n';

  @override
  String get whatsappShareText =>
      'Hey, check out my VoltLuxe laptop wishlist:\n';

  @override
  String get twitterShareText =>
      'Check out my @VoltLuxe laptop wishlist! 💻✨\n';

  @override
  String get myFavorites => 'My Favorites';

  @override
  String get emptyWishlistDescription =>
      'Tap the heart icon on any laptop card to bookmark products you like here.';

  @override
  String get exploreLaptops => 'Explore Laptops';

  @override
  String get noNotifications => 'No Notifications Yet';

  @override
  String get noNotificationsDescription =>
      'You are all caught up! Order status updates and special deals will appear here.';

  @override
  String get logoutDialogMessage =>
      'Are you sure you want to sign out of your VoltLuxe profile?';

  @override
  String get cancel => 'Cancel';

  @override
  String get accountProfile => 'Account Profile';

  @override
  String get settingsMenu => 'Settings Menu';

  @override
  String get myOrders => 'My Orders';

  @override
  String get loyaltyRewards => 'Loyalty Rewards';

  @override
  String get appSettings => 'App Settings';

  @override
  String get supportAndInfo => 'Support & Info';

  @override
  String get profileUpdated => 'Profile updated successfully!';

  @override
  String get phoneNumber => 'Phone Number';

  @override
  String get shippingAddress => 'Shipping Address';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get rewardTitle1 => '\$10 Store Discount';

  @override
  String get rewardDesc1 => 'Get \$10 off on any laptop checkout over \$500.';

  @override
  String get rewardTitle2 => 'Free Express Shipping';

  @override
  String get rewardDesc2 =>
      'Get complimentary express home delivery on your next purchase.';

  @override
  String get rewardTitle3 => '\$50 Store Credit Voucher';

  @override
  String get rewardDesc3 =>
      'Apply \$50 flat discount to any invoice in our partner stores.';

  @override
  String get rewardTitle4 => 'Extended 1-Year Warranty';

  @override
  String get rewardDesc4 =>
      'Extend technical hardware support on any purchase by 1 full year.';

  @override
  String insufficientPoints(String rewardTitle, int pointsNeeded) {
    return 'Insufficient points to redeem $rewardTitle! Need $pointsNeeded more points.';
  }

  @override
  String get confirmRedemption => 'Confirm Redemption';

  @override
  String confirmRedemptionMessage(String rewardTitle, int cost) {
    return 'Are you sure you want to redeem \"$rewardTitle\" for $cost points?';
  }

  @override
  String get redeem => 'Redeem';

  @override
  String get redemptionSuccessful => 'Redemption Successful!';

  @override
  String voucherCodeMessage(String rewardTitle) {
    return 'Your voucher code for $rewardTitle is:';
  }

  @override
  String get voucherCodeInstruction =>
      'Use this code at checkout to claim your reward.';

  @override
  String get awesome => 'Awesome';

  @override
  String get loyaltyRewardsTitle => 'Loyalty Rewards & Club';

  @override
  String get clubLevel => 'CLUB LEVEL';

  @override
  String tierMember(String tier) {
    return '$tier Tier Member';
  }

  @override
  String get availablePoints => 'Available Points';

  @override
  String nextLevelPoints(int pointsNeeded) {
    return 'Next Level: Platinum at $pointsNeeded pts';
  }

  @override
  String get redeemRewards => 'Redeem Rewards';

  @override
  String rewardCost(int cost) {
    return 'Cost: $cost pts';
  }

  @override
  String get personalization => 'Personalization';

  @override
  String get appLanguage => 'App Language';

  @override
  String get permissionsAndSecurity => 'Permissions & Security';

  @override
  String get pushNotifications => 'Push Notifications';

  @override
  String get biometricSecurityLock => 'Biometric Security Lock';

  @override
  String get aboutVoltLuxe => 'About VoltLuxe';

  @override
  String get voltLuxeMarketplace => 'VoltLuxe Marketplace';

  @override
  String get appVersion => 'Version 1.0.0 (Build 1)';

  @override
  String get aboutAppDescription =>
      'VoltLuxe is a multi-store electronic marketplace where users can browse top laptops from verified stores, perform side-by-side spec comparisons, bookmark favorites, and complete secure shipping checkouts.';

  @override
  String get copyrightNotice => '© 2026 VoltLuxe Inc. All rights reserved.';

  @override
  String get faqTitle => 'Frequently Asked Questions';

  @override
  String get faqQuestion1 => 'How does multi-store compare work?';

  @override
  String get faqAnswer1 =>
      'You can select up to 3 laptops across any certified store by clicking the compare button on the product card. Navigate to the Compare page from the top action bar to inspect spec configurations side-by-side.';

  @override
  String get faqQuestion2 => 'What does \"Certified Store\" mean?';

  @override
  String get faqAnswer2 =>
      'Certified Stores are vetted third-party sellers verified by VoltLuxe. They provide official brand warranties, verified stock levels, and safe shipping escrows.';

  @override
  String get faqQuestion3 => 'How can I apply a discount coupon?';

  @override
  String get faqAnswer3 =>
      'In your shopping cart, type the promo code (e.g. VOLTLUXE20) and click Apply. The 20% discount will automatically adjust your subtotal totals.';

  @override
  String get faqQuestion4 => 'What is your refund policy?';

  @override
  String get faqAnswer4 =>
      'All electronic purchases are backed by a 14-day replacement warranty. If your hardware suffers from manufacturer issues, you can submit a support ticket via help@voltluxe.com.';

  @override
  String get reviewSubmittedTitle => 'Review Submitted!';

  @override
  String get thankYouSharingExperience =>
      'Thank you for sharing your experience. Your review helps others make better choices.';

  @override
  String pointsEarnedValue(int points) {
    return '+$points Loyalty Points Earned!';
  }

  @override
  String newLoyaltyBalance(int balance) {
    return 'New balance: $balance points';
  }

  @override
  String get doneButton => 'Done';

  @override
  String get pointsHistory => 'Points History';

  @override
  String get checkoutDetails => 'Checkout Details';

  @override
  String get shippingInformation => 'Shipping Information';

  @override
  String get deliveryAddress => 'Delivery Address';

  @override
  String get contactPhoneNumber => 'Contact Phone Number';

  @override
  String get deliveryInstructionsOptional => 'Delivery Instructions (Optional)';

  @override
  String get deliveryInstructionsHint =>
      'e.g. Call before delivery, leave at door...';

  @override
  String itemDetailsCount(int count) {
    return '$count item(s) in your order';
  }

  @override
  String quantityAndPrice(int quantity, String price) {
    return 'Qty: $quantity × $price';
  }

  @override
  String get grandTotal => 'Grand Total';

  @override
  String get fillShippingDetailsError =>
      'Please fill in your shipping details first';

  @override
  String get proceedToPayment => 'Proceed to Payment';

  @override
  String get deliveryStatus => 'Delivery Status';

  @override
  String get orderPlacedTitle => 'Order Placed';

  @override
  String get orderPlacedDescription =>
      'Your order has been received and is being reviewed';

  @override
  String get dispatchedTitle => 'Dispatched';

  @override
  String get dispatchedDescription => 'Your order is on its way';

  @override
  String get deliveredTitle => 'Delivered';

  @override
  String get deliveredDescription =>
      'Your order has been delivered successfully';

  @override
  String get orderRecap => 'Order Recap';

  @override
  String get writeReviewButton => 'Write a Review';

  @override
  String get editButton => 'Edit';

  @override
  String get deleteReviewTitle => 'Delete Review';

  @override
  String get deleteReviewConfirmation =>
      'Are you sure you want to delete this review? This action cannot be undone.';

  @override
  String get cancelButton => 'Cancel';

  @override
  String get deleteButton => 'Delete';

  @override
  String get destinationDetails => 'Destination Details';

  @override
  String get billingSummary => 'Billing Summary';

  @override
  String get discountApplied => 'Discount Applied';

  @override
  String get totalAmountPaid => 'Total Amount Paid';

  @override
  String get noOrdersFound => 'No Orders Yet';

  @override
  String get noOrdersDescription =>
      'Start shopping from our marketplace to see your orders here.';

  @override
  String itemsCount(int count) {
    return '$count items';
  }

  @override
  String errorMessage(String message) {
    return 'Error: $message';
  }

  @override
  String get orderStatusDelivered => 'Delivered';

  @override
  String get orderStatusPending => 'Pending';

  @override
  String get orderStatusProcessing => 'Processing';

  @override
  String get orderStatusShipped => 'Shipped';

  @override
  String get orderStatusCancelled => 'Cancelled';

  @override
  String get simulatedPayment => 'Simulated Payment';

  @override
  String get creditCard => 'Credit Card';

  @override
  String get googlePay => 'Google Pay';

  @override
  String get payingAmount => 'Paying Amount';

  @override
  String get confirmPayment => 'Confirm Payment';

  @override
  String get voltluxeCard => 'VoltLuxe Card';

  @override
  String get cardholder => 'Cardholder';

  @override
  String get cardholderName => 'Cardholder Name';

  @override
  String get expires => 'Expires';

  @override
  String get cardNumber => 'Card Number';

  @override
  String get expirationDate => 'Expiration Date';

  @override
  String get cvv => 'CVV';

  @override
  String get googlePayCheckoutTitle => 'Google Pay Checkout';

  @override
  String get googlePayCheckoutDescription =>
      'Your Google Pay has been authenticated. Confirm payment to proceed.';

  @override
  String get orderPlacedSuccessfully => 'Order Placed Successfully! 🎉';

  @override
  String orderTransactionCode(String code) {
    return 'Order Transaction Code: $code';
  }

  @override
  String get reviewUpdatedSuccessfully => 'Review updated successfully!';

  @override
  String get selectStarRating => 'Please select a star rating';

  @override
  String get reviewDescriptionRequired => 'Please write a review description';

  @override
  String get editYourReview => 'Edit Your Review';

  @override
  String get writeAReview => 'Write a Review';

  @override
  String get yourRating => 'Your Rating';

  @override
  String get reviewTitleOptional => 'Review Title (Optional)';

  @override
  String get summarizeYourExperience =>
      'Summarize your experience in one line...';

  @override
  String get yourReview => 'Your Review';

  @override
  String get reviewPlaceholder =>
      'Tell us about your experience with this laptop. What did you like? What could be better?';

  @override
  String get addPhotosOptional => 'Add Photos (Optional)';

  @override
  String get reviewOptions => 'Review Options';

  @override
  String get postAnonymously => 'Post Anonymously';

  @override
  String get postAnonymouslySubtitle =>
      'Your name will appear as \"Anonymous User\"';

  @override
  String get reviewing => 'Reviewing';

  @override
  String loyaltyPointsEarned(int points) {
    return '+$points Loyalty Points';
  }

  @override
  String get tapStarToRate => 'Tap a star to rate';

  @override
  String get starRatingRequired => 'Star rating is required';

  @override
  String get ratingLabel1 => 'Poor';

  @override
  String get ratingLabel2 => 'Fair';

  @override
  String get ratingLabel3 => 'Good';

  @override
  String get ratingLabel4 => 'Very Good';

  @override
  String get ratingLabel5 => 'Excellent';

  @override
  String get addPhoto => 'Add Photo';

  @override
  String get pendingReviews => 'Pending Reviews';

  @override
  String earnLoyaltyPointsIncentive(int points) {
    return 'Earn $points pts per review';
  }

  @override
  String orderedDate(String date) {
    return 'Ordered: $date';
  }

  @override
  String ptsPerReview(int points) {
    return '$points pts per review';
  }

  @override
  String reviewReminderTitle(int count) {
    return 'You have $count item(s) to review!';
  }

  @override
  String get reviewReminderSubtitle =>
      'Share your experience and earn 50 loyalty points per review';

  @override
  String moreItemsCount(int count) {
    return '+$count more items';
  }

  @override
  String get reviewNowButton => 'Review Now';

  @override
  String get maybeLaterButton => 'Maybe Later';

  @override
  String reviewDueInDays(int days) {
    return 'REVIEW DUE IN ${days}D';
  }

  @override
  String get noDataAvailable => 'No data available';

  @override
  String get tryAgain => 'Try Again';

  @override
  String get noImagesInCategory => 'No images found in this category';

  @override
  String get noDetailsAvailable => 'No details available for this product.';

  @override
  String startingStreaming(String url) {
    return 'Starting streaming from: $url (API Prototype)';
  }

  @override
  String triggeredAction(String action) {
    return 'Triggered action: $action';
  }

  @override
  String get ratingPoor => 'Poor — Not satisfied';

  @override
  String get ratingFair => 'Fair — Below expectations';

  @override
  String get ratingGood => 'Good — Meets expectations';

  @override
  String get ratingGreat => 'Great — Above expectations';

  @override
  String get ratingExcellent => 'Excellent — Highly recommend!';

  @override
  String get tapAStarToRate => 'Tap a star to rate';

  @override
  String get adminDashboard => 'Admin Dashboard';

  @override
  String get platformOverview => 'Platform Overview';

  @override
  String get todayRevenue => 'Today\'s Revenue';

  @override
  String get todayOrders => 'Today\'s Orders';

  @override
  String get pendingRequest => 'Pending Request';

  @override
  String pendingSellers(int count) {
    return 'Pending Sellers ($count)';
  }

  @override
  String get quickManagementActions => 'Quick Management Actions';

  @override
  String get recentActivities => 'Recent Activities';

  @override
  String get reject => 'Reject';

  @override
  String get approve => 'Approve';

  @override
  String get viewAllOrders => 'View All Orders';

  @override
  String get manageActiveSellers => 'Manage Active Sellers';

  @override
  String get noRecentActivities => 'No recent activities';

  @override
  String orderStatusTile(String total, String status) {
    return 'Total: $total | Status: $status';
  }

  @override
  String orderStatusUpdated(String id, String status) {
    return 'Order $id status updated to $status';
  }

  @override
  String get setPending => 'Set Pending';

  @override
  String get setDispatched => 'Set Dispatched';

  @override
  String get setDelivered => 'Set Delivered';

  @override
  String get cancelOrder => 'Cancel Order';

  @override
  String get orderManagement => 'Order Management';

  @override
  String get activeSellers => 'Active Sellers';

  @override
  String get statusActive => 'Status: Active';

  @override
  String sellerSuspended(String storeId) {
    return 'Seller $storeId suspended';
  }

  @override
  String get suspend => 'Suspend';

  @override
  String get adminConsole => 'Admin Console';

  @override
  String get dashboardPanelComingSoon => 'Dashboard panel coming soon.';

  @override
  String get addHomepageSliderBanner => 'Add Homepage Slider Banner';

  @override
  String get subtitle => 'Subtitle';

  @override
  String get imageLinkUnsplash => 'Image Link (Unsplash)';

  @override
  String get actionTag => 'Action Tag (e.g. Shop now)';

  @override
  String get homepageBannersManager => 'Homepage Banners Manager';

  @override
  String get addSliderBanner => 'Add Slider Banner';

  @override
  String get addBanner => 'Add Banner';

  @override
  String get categoriesManagement => 'Categories Management';

  @override
  String get egWorkstation => 'e.g. Workstation';

  @override
  String get icon => 'Icon';

  @override
  String get egComputer => 'e.g. computer';

  @override
  String iconAndProductsCount(String iconName, int count) {
    return 'Icon: $iconName | Products Count: $count';
  }

  @override
  String get brandsManagement => 'Brands Management';

  @override
  String get brandName => 'Brand Name';

  @override
  String get egAcer => 'e.g. Acer';

  @override
  String get logoUrl => 'Logo URL';

  @override
  String get optionalLogoLink => 'Optional logo link';

  @override
  String productsCount(int count) {
    return 'Products count: $count';
  }

  @override
  String get addCouponPromoCode => 'Add Coupon Promo Code';

  @override
  String get promoCodePlaceholder => 'Promo Code (e.g. FLASH30)';

  @override
  String get discountValue => 'Discount Value';

  @override
  String get couponType => 'Type:';

  @override
  String get percentage => 'Percentage (%)';

  @override
  String get fixedAmount => 'Fixed Amount (\$)';

  @override
  String get generate => 'Generate';

  @override
  String get marketplaceCouponsCodeManager =>
      'Marketplace Coupons Code Manager';

  @override
  String get generateCoupon => 'Generate Coupon';

  @override
  String get promoCode => 'Promo Code';

  @override
  String get discount => 'Discount';

  @override
  String get couponTypeCol => 'Type';

  @override
  String get statusCol => 'Status';

  @override
  String get expiryCol => 'Expiry';

  @override
  String get actionsCol => 'Actions';

  @override
  String get toggleStatus => 'Toggle Status';

  @override
  String get forceExpire => 'Force Expire';

  @override
  String get delete => 'Delete';

  @override
  String get customerReviewModeration => 'Customer Review Moderation';

  @override
  String laptopReview(String laptopName) {
    return 'Laptop: $laptopName';
  }

  @override
  String get deletePermanently => 'Delete Permanently';

  @override
  String get marketplaceAnalyticsReports => 'Marketplace Analytics Reports';

  @override
  String get simulatingExport =>
      'Simulating export... PDF and Excel templates generated successfully.';

  @override
  String get exportAnalyticsToExcel => 'Export Analytics to Excel';

  @override
  String get monthlyOrderCountAnalytics => 'Monthly Order Count Analytics';

  @override
  String get taxesAndEscrowConfiguration => 'Taxes & Escrow Configuration';

  @override
  String get defaultTaxRate => 'Default Tax Rate (e.g. 0.12)';

  @override
  String get marketplaceShippingFee => 'Marketplace Shipping Fee (\$)';

  @override
  String get activePaymentChannels => 'Active Payment Channels';

  @override
  String get platformConfigUpdated =>
      'Platform configuration settings updated successfully.';

  @override
  String get savePlatformSettings => 'Save Platform Settings';

  @override
  String get orderManagementConsole => 'Order Management Console';

  @override
  String get orderIdCol => 'Order ID';

  @override
  String get dateCol => 'Date';

  @override
  String get paymentCol => 'Payment';

  @override
  String get totalCol => 'Total';

  @override
  String get changeStatusCol => 'Change Status';

  @override
  String get customerAccountsList => 'Customer Accounts List';

  @override
  String get avatarCol => 'Avatar';

  @override
  String get fullNameCol => 'Full Name';

  @override
  String get emailAddressCol => 'Email Address';

  @override
  String get phoneCol => 'Phone';

  @override
  String get sendBroadcastAnnouncement => 'Send Broadcast Announcement';

  @override
  String get subjectTitle => 'Subject Title';

  @override
  String get messageBody => 'Message Body';

  @override
  String get audience => 'Audience:';

  @override
  String get allUsers => 'All Users';

  @override
  String get sellersOnly => 'Sellers Only';

  @override
  String get sendBroadcast => 'Send Broadcast';

  @override
  String get revenueAnalyticsTrend => 'Revenue Analytics Trend';

  @override
  String get topLaptopsSalesShare => 'Top Laptops Sales Share';

  @override
  String editPriceTitle(String name) {
    return 'Edit Price: $name';
  }

  @override
  String get priceLabel => 'Price (\$)';

  @override
  String get save => 'Save';

  @override
  String get laptopModelName => 'Laptop Model Name';

  @override
  String get store => 'Store';

  @override
  String get stock => 'Stock';

  @override
  String get featureHotDeal => 'Feature / Hot Deal';

  @override
  String get adjustPrice => 'Adjust Price';

  @override
  String get deleteProduct => 'Delete Product';

  @override
  String get registerNewSellerStore => 'Register New Seller Store';

  @override
  String get storeName => 'Store Name';

  @override
  String get location => 'Location';

  @override
  String get phone => 'Phone';

  @override
  String get addStore => 'Add Store';

  @override
  String get pendingRegistrationRequests => 'Pending Registration Requests';

  @override
  String get activeSellersAndStorefronts => 'Active Sellers & Storefronts';

  @override
  String get addNewSeller => 'Add New Seller';

  @override
  String get statusActiveSeller =>
      'Status: Active Seller | Verified Marketplace Store';

  @override
  String get suspendStore => 'Suspend Store';

  @override
  String get lowStockItems => 'Low Stock Items';

  @override
  String get noOrdersWaiting => 'No orders waiting for dispatch';

  @override
  String addressDetails(String address) {
    return 'Address: $address';
  }

  @override
  String get acceptAndDispatch => 'Accept & Dispatch';

  @override
  String get allProductsWellStocked => 'All products are well stocked';

  @override
  String stockCountRemaining(int count) {
    return 'Stock count: $count units remaining';
  }

  @override
  String get noProductReviewsYet => 'No product reviews yet';

  @override
  String get reply => 'Reply';

  @override
  String quickStockUpdate(String name) {
    return 'Quick Stock Update: $name';
  }

  @override
  String get physicalStockCount => 'Physical Stock Count';

  @override
  String get update => 'Update';

  @override
  String get writeReviewReply => 'Write Review Reply';

  @override
  String get storeResponseMessage => 'Store Response Message';

  @override
  String get thankYouFeedback => 'Thank you for your feedback!';

  @override
  String get submitReply => 'Submit Reply';

  @override
  String get storeInventoryCatalog => 'Store Inventory Catalog';

  @override
  String get addProductToStore => 'Add Product to Store';

  @override
  String get editDetails => 'Edit Details';

  @override
  String get updateStock => 'Update Stock';

  @override
  String get remove => 'Remove';

  @override
  String get customerOrderManagement => 'Customer Order Management';

  @override
  String get method => 'Method';

  @override
  String get acceptOrder => 'Accept Order';

  @override
  String get rejectOrder => 'Reject Order';

  @override
  String get markDelivered => 'Mark Delivered';

  @override
  String get printInvoice => 'Print Invoice';

  @override
  String get customerProductReviews => 'Customer Product Reviews';

  @override
  String productReview(String name) {
    return 'Product: $name';
  }

  @override
  String get myStoreResponse => 'My Store Response:';

  @override
  String get respondToReview => 'Respond to Review';

  @override
  String get discountsFlashSalesManager => 'Discounts & Flash Sales Manager';

  @override
  String get createStoreCoupon => 'Create Store Coupon';

  @override
  String get couponCode => 'Coupon Code';

  @override
  String get storefrontProfileSettings => 'Storefront Profile Settings';

  @override
  String get contactInformation => 'Contact Information';

  @override
  String get storeEmailAddress => 'Store Email Address';

  @override
  String get storeSupportPhone => 'Store Support Phone';

  @override
  String get operationShippingSettings => 'Operation & Shipping Settings';

  @override
  String get operatingWorkingHours =>
      'Operating Working Hours (e.g. 09:00 - 18:00)';

  @override
  String get storeCourierShippingFee =>
      'Store Specific Courier Shipping Fee (\$)';

  @override
  String get coverVisuals => 'Cover Visuals';

  @override
  String get coverImageUrlLink => 'Cover Image URL link';

  @override
  String get storeProfileSettingsUpdated =>
      'Store Profile configuration settings updated successfully.';

  @override
  String get saveStoreSettings => 'Save Store Settings';

  @override
  String get addLaptopToStoreCatalog => 'Add Laptop to Store Catalog';

  @override
  String get retailPrice => 'Retail Price (\$)';

  @override
  String get initialInventoryStock => 'Initial Inventory Stock';

  @override
  String get mainProductImageLink => 'Main Product Image Link';

  @override
  String get processorCpuSpec => 'Processor (CPU) Spec';

  @override
  String get ramConfiguration => 'RAM configuration';

  @override
  String get storageConfiguration => 'Storage configuration';

  @override
  String get addProduct => 'Add Product';

  @override
  String editDetailsTitle(String name) {
    return 'Edit details: $name';
  }

  @override
  String get inventoryStock => 'Inventory Stock';

  @override
  String get saveDetails => 'Save Details';

  @override
  String adjustStockTitle(String name) {
    return 'Adjust Stock: $name';
  }

  @override
  String get availableUnitsCount => 'Available Units Count';

  @override
  String get invoiceDetails => 'Invoice details';

  @override
  String invoiceDate(String date) {
    return 'Date: $date';
  }

  @override
  String invoiceShipTo(String address) {
    return 'Ship to: $address';
  }

  @override
  String invoicePayment(String method) {
    return 'Payment: $method';
  }

  @override
  String get storeItems => 'Store Items:';

  @override
  String get invoiceSubtotal => 'Subtotal:';

  @override
  String get invoiceCourierShipping => 'Courier Shipping:';

  @override
  String get invoiceTotal => 'Invoice Total:';

  @override
  String get close => 'Close';

  @override
  String get simulatingPrintLayout =>
      'Simulating print layout... Document sent to printer queue.';

  @override
  String get printReceipt => 'Print Receipt';

  @override
  String get submitResponseToCustomerReview =>
      'Submit Response to Customer Review';

  @override
  String get responseBodyText => 'Response Body text';

  @override
  String get postReply => 'Post Reply';

  @override
  String get createStoreCouponDiscount => 'Create Store Coupon Discount';

  @override
  String get couponPromoCodePlaceholder => 'Coupon Promo Code (e.g. SAVE15)';

  @override
  String get discountPercentage => 'Discount Percentage (%)';

  @override
  String get createPromotion => 'Create Promotion';

  @override
  String get dashboardOverview => 'Dashboard Overview';

  @override
  String get sellerManagement => 'Seller Management';

  @override
  String get productManagement => 'Product Management';

  @override
  String get categoryAndBrand => 'Category & Brand';

  @override
  String get bannersSlider => 'Banners Slider';

  @override
  String get couponCodeManager => 'Coupon Code Manager';

  @override
  String get orderManager => 'Order Manager';

  @override
  String get customerAccounts => 'Customer Accounts';

  @override
  String get reviewModeration => 'Review Moderation';

  @override
  String get financialReports => 'Financial Reports';

  @override
  String get platformSettings => 'Platform Settings';

  @override
  String get totalRevenue => 'Total Revenue';

  @override
  String get monthlyRevenue => 'Monthly Revenue';

  @override
  String get todaySales => 'Today\'s Sales';

  @override
  String get totalOrders => 'Total Orders';

  @override
  String get completedOrders => 'Completed Orders';

  @override
  String get cancelledOrders => 'Cancelled Orders';

  @override
  String get activeCustomers => 'Active Customers';

  @override
  String get totalProductsCatalog => 'Total Products Catalog';

  @override
  String get outOfStockProducts => 'Out of Stock Products';

  @override
  String get platformStatistics => 'Platform Statistics';

  @override
  String get platformStatisticsSub =>
      'Real-time overview of the VoltLuxe marketplace ecosystem.';

  @override
  String get price => 'Price';

  @override
  String get expired => 'Expired';

  @override
  String get active => 'Active';

  @override
  String get inactive => 'Inactive';

  @override
  String get activate => 'Activate';

  @override
  String get block => 'Block';

  @override
  String get blocked => 'Blocked';

  @override
  String get unhide => 'Unhide';

  @override
  String get hideReview => 'Hide Review';

  @override
  String get dismissReport => 'Dismiss Report';

  @override
  String get flagReport => 'Flag/Report';

  @override
  String get reportSummary =>
      'Ready-for-export report templates: \n• Revenue Report (aggregated sales volume, tax collections, store revenues share)\n• Sellers Performance Summary (rating scores, active product counts, orders counts)\n• Product Catalog Statistics (average price, stock level warnings, hot deals click-through)\n• Customer History Log (purchase totals, loyalty points stats, registration growth)';

  @override
  String laptopLabel(String name) {
    return 'Laptop: $name';
  }

  @override
  String storePortal(String storeName) {
    return '$storeName Portal';
  }

  @override
  String get storeStatsSummary => 'Store Stats Summary';

  @override
  String reviewsCountLabel(int count) {
    return '($count reviews)';
  }

  @override
  String get totalSalesRevenue => 'Total Sales Revenue';

  @override
  String get orderDispatchQueue => 'Order Dispatch Queue';

  @override
  String get inventoryAlerts => 'Inventory Alerts';

  @override
  String get customerReviewsFeed => 'Customer Reviews Feed';

  @override
  String storeReply(String reply) {
    return 'Store Reply: $reply';
  }

  @override
  String get replyButton => 'Reply';

  @override
  String get storeOverview => 'Store Overview';

  @override
  String get myInventoryCatalog => 'My Inventory Catalog';

  @override
  String get ordersAndInvoices => 'Orders & Invoices';

  @override
  String get reviewsFeed => 'Reviews Feed';

  @override
  String get promotionsManager => 'Promotions Manager';

  @override
  String get storeSettingsTab => 'Store Settings';

  @override
  String get verifiedStore => 'Verified Store';

  @override
  String get panelComingSoon => 'Panel implementation coming soon.';

  @override
  String storeAnalytics(String storeName) {
    return '$storeName Analytics';
  }

  @override
  String get monitorStoreStatsSub =>
      'Monitor store sales volumes, customer ratings, and inventory warning levels.';

  @override
  String get storeRating => 'Store Rating';

  @override
  String verifiedReviewsLabel(int count) {
    return '$count verified reviews';
  }

  @override
  String get lowStockAlerts => 'Low Stock Alerts';

  @override
  String get lowStockSubtitle => 'Items < 3 units in stock';

  @override
  String get monthlySalesRevenueGraph => 'Monthly Sales Revenue Graph';

  @override
  String get orderStatusSplits => 'Order Status Splits';

  @override
  String get outOfStock => 'Out of Stock';

  @override
  String get lowStock => 'Low Stock';

  @override
  String get inStock => 'In Stock';

  @override
  String get pendingOrders => 'Pending Orders';
}
