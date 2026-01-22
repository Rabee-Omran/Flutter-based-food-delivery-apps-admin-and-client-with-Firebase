// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Food Delivery';

  @override
  String get login => 'Login';

  @override
  String get register => 'Register';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get fullName => 'Full Name';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get username => 'Username';

  @override
  String get phone => 'Phone';

  @override
  String get address => 'Address';

  @override
  String get dontHaveAccount => 'Don\'t have an account? Register';

  @override
  String get alreadyHaveAccount => 'Already have an account? Login';

  @override
  String get welcomeBack => 'Welcome Back';

  @override
  String get loginToContinue => 'Login to continue';

  @override
  String get createAccount => 'Create Account';

  @override
  String get signUpToGetStarted => 'Sign up to get started';

  @override
  String get enterYourEmail => 'Enter your email';

  @override
  String get enterYourPassword => 'Enter your password';

  @override
  String get enterYourFullName => 'Enter your full name';

  @override
  String get enterYourUsername => 'Enter your username';

  @override
  String get enterYourPhone => 'Enter your phone number';

  @override
  String get enterYourAddress => 'Enter your address';

  @override
  String get confirmYourPassword => 'Confirm your password';

  @override
  String get emailRequired => 'Email is required';

  @override
  String get emailInvalid => 'Please enter a valid email';

  @override
  String get passwordRequired => 'Password is required';

  @override
  String get passwordTooShort => 'Password must be at least 6 characters';

  @override
  String get fullNameRequired => 'Full name is required';

  @override
  String get usernameRequired => 'Username is required';

  @override
  String get phoneRequired => 'Phone number is required';

  @override
  String get phoneInvalid => 'Please enter a valid phone number';

  @override
  String get addressRequired => 'Address is required';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get pleaseConfirmPassword => 'Please confirm your password';

  @override
  String get retry => 'Retry';

  @override
  String get noInternetConnection => 'No Internet Connection';

  @override
  String get checkNetworkConnection =>
      'Please check your network connection and try again.';

  @override
  String get noInternetError =>
      'No internet connection. Please check your network.';

  @override
  String get serverError => 'Server error occurred';

  @override
  String get authenticationFailed => 'Authentication failed';

  @override
  String get userNotFound => 'No user found with this email';

  @override
  String get userNotAuthenticated =>
      'User not authenticated. Please login again.';

  @override
  String get usernameNotFound => 'Username not found';

  @override
  String get wrongPassword => 'Wrong password';

  @override
  String get emailAlreadyInUse => 'Email already in use';

  @override
  String get invalidEmail => 'Invalid email address';

  @override
  String get usernameAlreadyInUse => 'Username already in use';

  @override
  String get weakPassword => 'Password is too weak';

  @override
  String get userDisabled => 'This user has been disabled';

  @override
  String get tooManyRequests => 'Too many requests. Please try again later';

  @override
  String get operationNotAllowed => 'Operation not allowed';

  @override
  String get userNotFoundError => 'User not found';

  @override
  String get failedToCreateUser => 'Failed to create user';

  @override
  String get restaurantsPage => 'Restaurants Page';

  @override
  String get comingSoon => 'Coming soon...';

  @override
  String get restaurants => 'Restaurants';

  @override
  String get menuPageComingSoon => 'Menu Page - Coming Soon';

  @override
  String get cartPageComingSoon => 'Cart Page - Coming Soon';

  @override
  String get cart => 'Cart';

  @override
  String get ordersPageComingSoon => 'Orders Page - Coming Soon';

  @override
  String get profilePageComingSoon => 'Profile Page - Coming Soon';

  @override
  String envVariableRequired(Object key) {
    return 'Environment variable $key is required but not found';
  }

  @override
  String get searchRestaurants => 'Search restaurants...';

  @override
  String get noRestaurantsFound => 'No restaurants found';

  @override
  String get cuisine => 'Cuisine';

  @override
  String get rating => 'Rating';

  @override
  String get viewMenu => 'View Menu';

  @override
  String get restaurantDetails => 'Restaurant Details';

  @override
  String get allCuisines => 'All Cuisines';

  @override
  String get profile => 'Profile';

  @override
  String get settings => 'Settings';

  @override
  String get logout => 'Logout';

  @override
  String get logoutConfirmation => 'Confirm Logout';

  @override
  String get logoutMessage => 'Are you sure you want to logout?';

  @override
  String get cancel => 'Cancel';

  @override
  String get viewDetails => 'View Details';

  @override
  String get minute => 'min';

  @override
  String get hour => 'hr';

  @override
  String get orderCreated => 'Order Created';

  @override
  String get orderConfirmed => 'Order Confirmed';

  @override
  String get driverAssigned => 'Driver Assigned';

  @override
  String get onTheWay => 'On The Way';

  @override
  String get delivered => 'Delivered';

  @override
  String get canceled => 'Canceled';

  @override
  String get etaPrefix => 'ETA:';

  @override
  String get orderTimeline => 'Order Timeline';

  @override
  String get editProfile => 'Edit Profile';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get changeLanguage => 'Change Language';

  @override
  String get english => 'English';

  @override
  String get arabic => 'Arabic';

  @override
  String get language => 'Language';

  @override
  String get profileUpdated => 'Profile updated successfully';

  @override
  String get menu => 'Menu';

  @override
  String get soldOut => 'SOLD OUT';

  @override
  String get currency => 'S.P';

  @override
  String get addToCart => 'Add to Cart';

  @override
  String get itemsInCart => 'items in cart';

  @override
  String get checkout => 'Checkout';

  @override
  String get total => 'Total';

  @override
  String get placeOrder => 'Place Order';

  @override
  String get deliveryAddress => 'Delivery Address';

  @override
  String get emptyCart => 'Your cart is empty';

  @override
  String get orderPlaced => 'Order Placed Successfully!';

  @override
  String get backToHome => 'Back to Home';

  @override
  String get paymentMethod => 'Payment Method';

  @override
  String get cashOnDelivery => 'Cash on Delivery';

  @override
  String get creditCard => 'Credit Card';

  @override
  String get paypal => 'PayPal';

  @override
  String get estimatedDelivery => 'Estimated Delivery';

  @override
  String get orderId => 'Order ID';

  @override
  String get trackOrder => 'Track Order (Coming Soon)';

  @override
  String addedToCart(String item) {
    return '$item added to cart';
  }

  @override
  String get cartErrorSingleRestaurant =>
      'You can only order from one restaurant at a time.';

  @override
  String get cartErrorEmpty => 'Cart is empty';

  @override
  String get cartErrorAddressRequired => 'Address is required';

  @override
  String get cartErrorUserNotLoggedIn => 'User not logged in';

  @override
  String get trackingTitle => 'Order Tracking';

  @override
  String get orderStatus => 'Order Status';

  @override
  String get deliveryStatus => 'Delivery Status';

  @override
  String get eta => 'Estimated Delivery';

  @override
  String get driverLocation => 'Driver Location';

  @override
  String get driverLocationUnavailable => 'Driver location not available yet';

  @override
  String get orderNotFound => 'Order not found. Please check the order ID.';

  @override
  String get connectionError => 'Connection issue. Please check your internet.';

  @override
  String get genericError =>
      'Unable to load tracking information. Please try again.';

  @override
  String get statusPending => 'Pending';

  @override
  String get statusConfirmed => 'Confirmed';

  @override
  String get statusDelivered => 'Delivered';

  @override
  String get statusCanceled => 'Canceled';

  @override
  String get deliveryAssigned => 'Driver Assigned';

  @override
  String get deliveryOnTheWay => 'On the Way';

  @override
  String get deliveryDelivered => 'Delivered';

  @override
  String get backToRestaurants => 'Back to Restaurants';

  @override
  String get orderProgress => 'Order Progress';

  @override
  String get orderPlacedStage => 'Order Placed';

  @override
  String get confirmedStage => 'Confirmed';

  @override
  String get driverAssignedStage => 'Driver Assigned';

  @override
  String get onTheWayStage => 'On the Way';

  @override
  String get deliveredStage => 'Delivered';

  @override
  String get calculating => 'Calculating...';

  @override
  String get trackOrderButton => 'Track Order';

  @override
  String get myOrders => 'My Orders';

  @override
  String get noOrdersYet => 'No orders yet';

  @override
  String get startOrderingNow =>
      'Start ordering from your favorite restaurants';

  @override
  String get browseRestaurants => 'Browse Restaurants';

  @override
  String get selectDeliveryLocation => 'Select Delivery Location';

  @override
  String get confirm => 'Confirm';

  @override
  String get locationSelected => 'Location Selected';

  @override
  String get selectLocationOnMap => 'Select Location on Map';

  @override
  String get tapOnMapToSelectLocation =>
      'Tap on the map to select your location';

  @override
  String get minutes => 'min';

  @override
  String get hours => 'hr';

  @override
  String get locationRequired =>
      'Please select your delivery location on the map';

  @override
  String get orderItems => 'Order Items';

  @override
  String get leaveReview => 'Leave Review';

  @override
  String get reviewSubtitle => 'How was your experience?';

  @override
  String get rateYourExperience => 'Rate Your Experience';

  @override
  String get reviewComment => 'Comment (Optional)';

  @override
  String get reviewCommentHint => 'Tell us more about your experience...';

  @override
  String get submitReview => 'Submit Review';

  @override
  String get reviewSubmittedSuccess => 'Thank you for your feedback!';

  @override
  String get ratingPoor => 'Poor';

  @override
  String get ratingFair => 'Fair';

  @override
  String get ratingGood => 'Good';

  @override
  String get ratingVeryGood => 'Very Good';

  @override
  String get ratingExcellent => 'Excellent';

  @override
  String get leaveFeedback => 'Leave Feedback';

  @override
  String get reviews => 'Reviews';

  @override
  String get noReviewsYet => 'No reviews yet';

  @override
  String get theme => 'Theme';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get lightMode => 'Light Mode';

  @override
  String get appearance => 'Appearance';

  @override
  String get selectVariants => 'Please select one option for each variant';

  @override
  String get variants => 'Variants';
}
