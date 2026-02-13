class AppRoutes {
  // Authentication Routes
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String verifyOtp = '/verify-otp';
  static const String resetPassword = '/reset-password';

  // Main App Routes
  static const String home = '/home';
  static const String dashboard = '/dashboard';

  // Product Routes
  static const String productDetail = '/product-detail';
  static const String productReviews = '/product-reviews';
  static const String addReview = '/add-review';
  static const String categoryProducts = '/category-products';
  static const String featuredProducts = '/featured-products';
  static const String deals = '/deals';
  static const String recentlyViewed = '/recently-viewed';
  static const String search = '/search';
  static const String searchResults = '/search-results';
  static const String filter = '/filter';

  // Cart & Checkout Routes
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String checkoutAddress = '/checkout/address';
  static const String checkoutPayment = '/checkout/payment';
  static const String checkoutReview = '/checkout/review';
  static const String orderConfirmation = '/order-confirmation';

  // Order Routes
  static const String orders = '/orders';
  static const String orderDetail = '/order-detail';
  static const String trackOrder = '/track-order';
  static const String orderHistory = '/order-history';
  static const String returns = '/returns';

  // Address Routes
  static const String addresses = '/addresses';
  static const String addAddress = '/addresses/add';
  static const String editAddress = '/addresses/edit';
  static const String addressSelection = '/address-selection';

  // Profile Routes
  static const String profile = '/profile';
  static const String editProfile = '/profile/edit';
  static const String changePassword = '/profile/change-password';
  static const String notificationSettings = '/profile/notifications';

  // Wishlist Routes
  static const String wishlist = '/wishlist';

  // Payment Routes
  static const String paymentMethods = '/payment-methods';
  static const String addPaymentMethod = '/payment-methods/add';
  static const String editPaymentMethod = '/payment-methods/edit';

  // Categories Routes
  static const String categories = '/categories';
  static const String subcategories = '/subcategories';

  // Location Routes
  static const String location = '/location';
  static const String locationPicker = '/location-picker';

  // Notification Routes
  static const String notifications = '/notifications';
  static const String notificationDetail = '/notifications/detail';

  // Help & Support Routes
  static const String help = '/help';
  static const String faq = '/faq';
  static const String contactUs = '/contact-us';
  static const String aboutUs = '/about-us';
  static const String privacyPolicy = '/privacy-policy';
  static const String termsConditions = '/terms-conditions';

  // Loyalty & Rewards
  static const String loyalty = '/loyalty';
  static const String rewards = '/rewards';
  static const String coupons = '/coupons';

  // Settings
  static const String settings = '/settings';
  static const String language = '/language';
  static const String theme = '/theme';
  static const String security = '/security';

  // Special Routes
  static const String flashSale = '/flash-sale';
  static const String dailyDeals = '/daily-deals';
  static const String seasonalOffers = '/seasonal-offers';
  static const String recipeSuggestions = '/recipe-suggestions';
  static const String mealPlanning = '/meal-planning';
  static const String subscription = '/subscription';

  /// Recommended
  static const String recommended = '/recommended';
}
