// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'توصيل الطعام';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get register => 'التسجيل';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get fullName => 'الاسم الكامل';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get username => 'اسم المستخدم';

  @override
  String get phone => 'الهاتف';

  @override
  String get address => 'العنوان';

  @override
  String get dontHaveAccount => 'ليس لديك حساب؟ التسجيل';

  @override
  String get alreadyHaveAccount => 'هل لديك حساب بالفعل؟ تسجيل الدخول';

  @override
  String get welcomeBack => 'مرحبا بعودتك';

  @override
  String get loginToContinue => 'سجل الدخول للمتابعة';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get signUpToGetStarted => 'سجل للبدء';

  @override
  String get enterYourEmail => 'أدخل بريدك الإلكتروني';

  @override
  String get enterYourPassword => 'أدخل كلمة المرور';

  @override
  String get enterYourFullName => 'أدخل اسمك الكامل';

  @override
  String get enterYourUsername => 'أدخل اسم المستخدم';

  @override
  String get enterYourPhone => 'أدخل رقم الهاتف';

  @override
  String get enterYourAddress => 'أدخل العنوان';

  @override
  String get confirmYourPassword => 'تأكيد كلمة المرور';

  @override
  String get emailRequired => 'البريد الإلكتروني مطلوب';

  @override
  String get emailInvalid => 'يرجى إدخال بريد إلكتروني صالح';

  @override
  String get passwordRequired => 'كلمة المرور مطلوبة';

  @override
  String get passwordTooShort => 'يجب أن تتكون كلمة المرور من 6 أحرف على الأقل';

  @override
  String get fullNameRequired => 'الاسم الكامل مطلوب';

  @override
  String get usernameRequired => 'اسم المستخدم مطلوب';

  @override
  String get phoneRequired => 'رقم الهاتف مطلوب';

  @override
  String get phoneInvalid => 'يرجى إدخال رقم هاتف صالح';

  @override
  String get addressRequired => 'العنوان مطلوب';

  @override
  String get passwordsDoNotMatch => 'كلمات المرور غير متطابقة';

  @override
  String get pleaseConfirmPassword => 'يرجى تأكيد كلمة المرور';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get noInternetConnection => 'لا يوجد اتصال بالإنترنت';

  @override
  String get checkNetworkConnection =>
      'يرجى التحقق من اتصال الشبكة والمحاولة مرة أخرى.';

  @override
  String get noInternetError =>
      'لا يوجد اتصال بالإنترنت. يرجى التحقق من الشبكة.';

  @override
  String get serverError => 'حدث خطأ في الخادم';

  @override
  String get authenticationFailed => 'فشل المصادقة';

  @override
  String get userNotFound => 'لم يتم العثور على مستخدم بهذا البريد الإلكتروني';

  @override
  String get userNotAuthenticated =>
      'المستخدم غير مسجل. يرجى تسجيل الدخول مرة أخرى.';

  @override
  String get usernameNotFound => 'اسم المستخدم غير موجود';

  @override
  String get wrongPassword => 'كلمة مرور خاطئة';

  @override
  String get emailAlreadyInUse => 'البريد الإلكتروني مستخدم بالفعل';

  @override
  String get invalidEmail => 'عنوان بريد إلكتروني غير صالح';

  @override
  String get usernameAlreadyInUse => 'اسم المستخدم موجود بالفعل';

  @override
  String get weakPassword => 'كلمة المرور ضعيفة جدا';

  @override
  String get userDisabled => 'تم تعطيل هذا المستخدم';

  @override
  String get tooManyRequests => 'طلبات كثيرة جدا. يرجى المحاولة مرة أخرى لاحقا';

  @override
  String get operationNotAllowed => 'العملية غير مسموح بها';

  @override
  String get userNotFoundError => 'المستخدم غير موجود';

  @override
  String get failedToCreateUser => 'فشل إنشاء المستخدم';

  @override
  String get restaurantsPage => 'صفحة المطاعم';

  @override
  String get comingSoon => 'قريبا...';

  @override
  String get restaurants => 'المطاعم';

  @override
  String get menuPageComingSoon => 'صفحة القائمة - قريبا';

  @override
  String get cartPageComingSoon => 'صفحة السلة - قريبا';

  @override
  String get cart => 'السلة';

  @override
  String get ordersPageComingSoon => 'صفحة الطلبات - قريبا';

  @override
  String get profilePageComingSoon => 'صفحة الملف الشخصي - قريبا';

  @override
  String envVariableRequired(Object key) {
    return 'متغير البيئة $key مطلوب ولكن لم يتم العثور عليه';
  }

  @override
  String get searchRestaurants => 'البحث عن مطاعم...';

  @override
  String get noRestaurantsFound => 'لم يتم العثور على مطاعم';

  @override
  String get cuisine => 'المطبخ';

  @override
  String get rating => 'التقييم';

  @override
  String get viewMenu => 'عرض القائمة';

  @override
  String get restaurantDetails => 'تفاصيل المطعم';

  @override
  String get allCuisines => 'كل المطابخ';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get settings => 'الإعدادات';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get logoutConfirmation => 'تأكيد تسجيل الخروج';

  @override
  String get logoutMessage => 'هل أنت متأكد من تسجيل الخروج؟';

  @override
  String get cancel => 'إلغاء';

  @override
  String get viewDetails => 'عرض التفاصيل';

  @override
  String get minute => 'دقيقة';

  @override
  String get hour => 'ساعة';

  @override
  String get orderCreated => 'تم إنشاء الطلب';

  @override
  String get orderConfirmed => 'تم تأكيد الطلب';

  @override
  String get driverAssigned => 'تم تعيين السائق';

  @override
  String get onTheWay => 'في الطريق';

  @override
  String get delivered => 'تم التوصيل';

  @override
  String get canceled => 'ملغي';

  @override
  String get etaPrefix => 'الوقت المتوقع:';

  @override
  String get orderTimeline => 'الجدول الزمني للطلب';

  @override
  String get editProfile => 'تعديل الملف الشخصي';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get changeLanguage => 'تغيير اللغة';

  @override
  String get english => 'الإنجليزية';

  @override
  String get arabic => 'العربية';

  @override
  String get language => 'اللغة';

  @override
  String get profileUpdated => 'تم تحديث الملف الشخصي بنجاح';

  @override
  String get menu => 'القائمة';

  @override
  String get soldOut => 'نفدت الكمية';

  @override
  String get currency => 'ل.س';

  @override
  String get addToCart => 'أضف إلى السلة';

  @override
  String get itemsInCart => 'عناصر في السلة';

  @override
  String get checkout => 'الدفع';

  @override
  String get total => 'المجموع';

  @override
  String get placeOrder => 'إتمام الطلب';

  @override
  String get deliveryAddress => 'عنوان التوصيل';

  @override
  String get emptyCart => 'سلتك فارغة';

  @override
  String get orderPlaced => 'تم الطلب بنجاح!';

  @override
  String get backToHome => 'العودة للرئيسية';

  @override
  String get paymentMethod => 'طريقة الدفع';

  @override
  String get cashOnDelivery => 'الدفع عند الاستلام';

  @override
  String get creditCard => 'بطاقة ائتمان';

  @override
  String get paypal => 'باي بال';

  @override
  String get estimatedDelivery => 'وقت التوصيل المتوقع';

  @override
  String get orderId => 'رقم الطلب';

  @override
  String get trackOrder => 'تتبع الطلب (قريباً)';

  @override
  String addedToCart(String item) {
    return 'تم إضافة $item للسلة';
  }

  @override
  String get cartErrorSingleRestaurant =>
      'يمكنك الطلب من مطعم واحد فقط في المرة الواحدة.';

  @override
  String get cartErrorEmpty => 'السلة فارغة';

  @override
  String get cartErrorAddressRequired => 'العنوان مطلوب';

  @override
  String get cartErrorUserNotLoggedIn => 'يجب تسجيل الدخول';

  @override
  String get trackingTitle => 'تتبع الطلب';

  @override
  String get orderStatus => 'حالة الطلب';

  @override
  String get deliveryStatus => 'حالة التوصيل';

  @override
  String get eta => 'الوقت المتوقع للتوصيل';

  @override
  String get driverLocation => 'موقع السائق';

  @override
  String get driverLocationUnavailable => 'موقع السائق غير متوفر حالياً';

  @override
  String get orderNotFound => 'الطلب غير موجود. يرجى التحقق من رقم الطلب.';

  @override
  String get connectionError => 'مشكلة في الاتصال. يرجى التحقق من الإنترنت.';

  @override
  String get genericError =>
      'تعذر تحميل معلومات التتبع. يرجى المحاولة مرة أخرى.';

  @override
  String get statusPending => 'قيد الانتظار';

  @override
  String get statusConfirmed => 'مؤكد';

  @override
  String get statusDelivered => 'تم التوصيل';

  @override
  String get statusCanceled => 'ملغى';

  @override
  String get deliveryAssigned => 'تم تعيين السائق';

  @override
  String get deliveryOnTheWay => 'في الطريق';

  @override
  String get deliveryDelivered => 'تم التوصيل';

  @override
  String get backToRestaurants => 'العودة للمطاعم';

  @override
  String get orderProgress => 'تقدم الطلب';

  @override
  String get orderPlacedStage => 'تم الطلب';

  @override
  String get confirmedStage => 'مؤكد';

  @override
  String get driverAssignedStage => 'تم تعيين السائق';

  @override
  String get onTheWayStage => 'في الطريق';

  @override
  String get deliveredStage => 'تم التوصيل';

  @override
  String get calculating => 'جاري الحساب...';

  @override
  String get trackOrderButton => 'تتبع الطلب';

  @override
  String get myOrders => 'طلباتي';

  @override
  String get noOrdersYet => 'لا توجد طلبات بعد';

  @override
  String get startOrderingNow => 'ابدأ الطلب من مطاعمك المفضلة';

  @override
  String get browseRestaurants => 'تصفح المطاعم';

  @override
  String get selectDeliveryLocation => 'اختر موقع التوصيل';

  @override
  String get confirm => 'تأكيد';

  @override
  String get locationSelected => 'تم اختيار الموقع';

  @override
  String get selectLocationOnMap => 'اختر الموقع على الخريطة';

  @override
  String get tapOnMapToSelectLocation => 'اضغط على الخريطة لاختيار موقعك';

  @override
  String get minutes => 'دقيقة';

  @override
  String get hours => 'ساعة';

  @override
  String get locationRequired => 'يرجى اختيار موقع التوصيل على الخريطة';

  @override
  String get orderItems => 'عناصر الطلب';

  @override
  String get leaveReview => 'ترك تقييم';

  @override
  String get reviewSubtitle => 'كيف كانت تجربتك؟';

  @override
  String get rateYourExperience => 'قيّم تجربتك';

  @override
  String get reviewComment => 'تعليق (اختياري)';

  @override
  String get reviewCommentHint => 'أخبرنا المزيد عن تجربتك...';

  @override
  String get submitReview => 'إرسال التقييم';

  @override
  String get reviewSubmittedSuccess => 'شكراً لك على ملاحظاتك!';

  @override
  String get ratingPoor => 'سيء';

  @override
  String get ratingFair => 'مقبول';

  @override
  String get ratingGood => 'جيد';

  @override
  String get ratingVeryGood => 'جيد جداً';

  @override
  String get ratingExcellent => 'ممتاز';

  @override
  String get leaveFeedback => 'ترك تقييم';

  @override
  String get reviews => 'التقييمات';

  @override
  String get noReviewsYet => 'لا توجد تقييمات بعد';

  @override
  String get theme => 'المظهر';

  @override
  String get darkMode => 'الوضع الداكن';

  @override
  String get lightMode => 'الوضع الفاتح';

  @override
  String get appearance => 'المظهر';

  @override
  String get selectVariants => 'يرجى اختيار خيار واحد لكل متغير';

  @override
  String get variants => 'المتغيرات';
}
