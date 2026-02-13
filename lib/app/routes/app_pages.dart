import 'package:get/get.dart';
import 'package:grocery_app/app/bindings/home_binding.dart';
import 'package:grocery_app/app/core/routes/app_router.dart';
import 'package:grocery_app/app/presentation/screens/auth/forgot_password_screen.dart';
import 'package:grocery_app/app/presentation/screens/auth/login_screen.dart';
import 'package:grocery_app/app/presentation/screens/auth/register_screen.dart';
import 'package:grocery_app/app/presentation/screens/cart/cart_screen.dart';
import 'package:grocery_app/app/presentation/screens/checkout/checkout_screen.dart';
import 'package:grocery_app/app/presentation/screens/home/home_screen.dart';
import 'package:grocery_app/app/presentation/screens/onboarding/onboarding_screen.dart';
import 'package:grocery_app/app/presentation/screens/products/product_detail_screen.dart';
import 'package:grocery_app/app/presentation/screens/profile/profile_screen.dart';
import 'package:grocery_app/app/presentation/screens/splash/splash_screen.dart';
import 'package:grocery_app/screens/checkout_address_screen.dart';
import 'package:grocery_app/screens/checkout_payment_screen.dart';
import 'package:grocery_app/screens/orders_screen.dart';

class AppPages {
  static final routes = [
    // Splash & Onboarding
    GetPage(name: AppRoutes.splash, page: () => SplashScreen()),
    GetPage(name: AppRoutes.onboarding, page: () => OnboardingScreen()),

    // Authentication
    GetPage(
      name: AppRoutes.login,
      page: () => LoginScreen(),
      // binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => RegisterScreen(),
      // binding: AuthBinding(),
    ),
    GetPage(name: AppRoutes.forgotPassword, page: () => ForgotPasswordScreen()),
    // GetPage(name: AppRoutes.verifyOtp, page: () => VerifyOtpScreen()),
    // GetPage(name: AppRoutes.resetPassword, page: () => ResetPasswordScreen()),

    // Main App
    GetPage(
      name: AppRoutes.home,
      page: () => HomeScreen(),
      binding: HomeBinding(),
    ),

    // Products
    GetPage(
      name: AppRoutes.productDetail,
      page: () => ProductDetailScreen(productId: null),
      // binding: ProductBinding(),
    ),
    // GetPage(name: AppRoutes.productReviews, page: () => ProductReviewsScreen()),
    // GetPage(name: AppRoutes.addReview, page: () => AddReviewScreen()),
    // GetPage(
    //   name: AppRoutes.categoryProducts,
    //   page: () => CategoryProductsScreen(),
    // ),
    // GetPage(
    //   name: AppRoutes.featuredProducts,
    //   page: () => FeaturedProductsScreen(),
    // ),
    // GetPage(name: AppRoutes.deals, page: () => DealsScreen()),
    // GetPage(name: AppRoutes.recentlyViewed, page: () => RecentlyViewedScreen()),
    // GetPage(name: AppRoutes.search, page: () => SearchScreen()),
    // GetPage(name: AppRoutes.searchResults, page: () => SearchResultsScreen()),
    // GetPage(name: AppRoutes.filter, page: () => FilterScreen()),

    // Cart & Checkout
    GetPage(
      name: AppRoutes.cart,
      page: () => CartScreen(),
      // binding: CartBinding(),
    ),
    GetPage(
      name: AppRoutes.checkout,
      page: () => CheckoutScreen(),
      // binding: CheckoutBinding(),
    ),
    GetPage(
      name: AppRoutes.checkoutAddress,
      page: () => CheckoutAddressScreen(),
    ),
    GetPage(
      name: AppRoutes.checkoutPayment,
      page: () => CheckoutPaymentScreen(),
    ),
    // GetPage(name: AppRoutes.checkoutReview, page: () => CheckoutReviewScreen()),
    // GetPage(
    //   name: AppRoutes.orderConfirmation,
    //   page: () => OrderConfirmationScreen(),
    // ),

    // Orders
    GetPage(name: AppRoutes.orders, page: () => OrdersScreen()),
    // GetPage(name: AppRoutes.orderDetail, page: () => OrderDetailScreen()),
    // GetPage(name: AppRoutes.trackOrder, page: () => TrackOrderScreen()),
    // GetPage(name: AppRoutes.orderHistory, page: () => OrderHistoryScreen()),
    // GetPage(name: AppRoutes.returns, page: () => ReturnsScreen()),

    // Address Management
    // GetPage(
    //   name: AppRoutes.addresses,
    //   page: () => AddressesScreen(),
    //   // binding: AddressBinding(),
    // ),
    // GetPage(name: AppRoutes.addAddress, page: () => AddAddressScreen()),
    // GetPage(name: AppRoutes.editAddress, page: () => EditAddressScreen()),
    // GetPage(
    //   name: AppRoutes.addressSelection,
    //   page: () => AddressSelectionScreen(),
    // ),

    // Profile
    GetPage(
      name: AppRoutes.profile,
      page: () => ProfileScreen(),
      // binding: ProfileBinding(),
    ),
    // GetPage(name: AppRoutes.editProfile, page: () => EditProfileScreen()),
    // GetPage(name: AppRoutes.changePassword, page: () => ChangePasswordScreen()),
    // GetPage(
    //   name: AppRoutes.notificationSettings,
    //   page: () => NotificationSettingsScreen(),
    // ),

    // Wishlist
    // GetPage(
    //   name: AppRoutes.wishlist,
    //   page: () => WishlistScreen(),
    //   // binding: WishlistBinding(),
    // ),

    // Payment Methods
    // GetPage(name: AppRoutes.paymentMethods, page: () => PaymentMethodsScreen()),
    // GetPage(
    //   name: AppRoutes.addPaymentMethod,
    //   page: () => AddPaymentMethodScreen(),
    // ),
    // GetPage(
    //   name: AppRoutes.editPaymentMethod,
    //   page: () => EditPaymentMethodScreen(),
    // ),

    // Categories
    // GetPage(name: AppRoutes.categories, page: () => CategoriesScreen()),
    // GetPage(name: AppRoutes.subcategories, page: () => SubcategoriesScreen()),

    // // Location
    // GetPage(name: AppRoutes.location, page: () => LocationScreen()),
    // GetPage(name: AppRoutes.locationPicker, page: () => LocationPickerScreen()),

    // // Notifications
    // GetPage(name: AppRoutes.notifications, page: () => NotificationsScreen()),
    // GetPage(
    //   name: AppRoutes.notificationDetail,
    //   page: () => NotificationDetailScreen(),
    // ),

    // Help & Support
    // GetPage(name: AppRoutes.help, page: () => HelpScreen()),
    // GetPage(name: AppRoutes.faq, page: () => FaqScreen()),
    // GetPage(name: AppRoutes.contactUs, page: () => ContactUsScreen()),
    // GetPage(name: AppRoutes.aboutUs, page: () => AboutUsScreen()),
    // GetPage(name: AppRoutes.privacyPolicy, page: () => PrivacyPolicyScreen()),
    // GetPage(
    //   name: AppRoutes.termsConditions,
    //   page: () => TermsConditionsScreen(),
    // ),

    // // Loyalty & Rewards
    // GetPage(name: AppRoutes.loyalty, page: () => LoyaltyScreen()),
    // GetPage(name: AppRoutes.rewards, page: () => RewardsScreen()),
    // GetPage(name: AppRoutes.coupons, page: () => CouponsScreen()),

    // // Settings
    // GetPage(name: AppRoutes.settings, page: () => SettingsScreen()),
    // GetPage(name: AppRoutes.language, page: () => LanguageScreen()),
    // GetPage(name: AppRoutes.theme, page: () => ThemeScreen()),
    // GetPage(name: AppRoutes.security, page: () => SecurityScreen()),

    // // Special Features
    // GetPage(name: AppRoutes.flashSale, page: () => FlashSaleScreen()),
    // GetPage(name: AppRoutes.dailyDeals, page: () => DailyDealsScreen()),
    // GetPage(name: AppRoutes.seasonalOffers, page: () => SeasonalOffersScreen()),
    // GetPage(
    //   name: AppRoutes.recipeSuggestions,
    //   page: () => RecipeSuggestionsScreen(),
    // ),
    // GetPage(name: AppRoutes.mealPlanning, page: () => MealPlanningScreen()),
    // GetPage(name: AppRoutes.subscription, page: () => SubscriptionScreen()),
  ];
}
