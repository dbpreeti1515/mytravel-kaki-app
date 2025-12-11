class AppUrls {
  static final String _baseUrl = "https://api.mytravelkaki.com";
  // static final String _baseUrl = "https://kaki-server.onrender.com";
  // static final String _baseUrl = "http://47.250.92.242:3000";
  static final String deepLinkVideo = "";

  static Uri setUrls(String uri) {
    return Uri.parse("$_baseUrl$uri");
  }

  static const String dummyProfilePic =
      "https://w7.pngwing.com/pngs/722/101/png-transparent-computer-icons-user-profile-circle-abstract-miscellaneous-rim-account.png";

  final googleAPIUrl = "https://maps.googleapis.com/maps/api";
  static const String googleAddresUrl =
      'https://maps.googleapis.com/maps/api/place/autocomplete/json';

  static const String distanceMatrixUrl =
      "https://maps.googleapis.com/maps/api/distancematrix/json";

  static const String kplacesApiKey = 'AIzaSyBAk_0ajt79misplo0srcLSWzjPnZSDRzQ';

  static const String distanceMatrixKey =
      'AIzaSyBAk_0ajt79misplo0srcLSWzjPnZSDRzQ';

  // -- Auth
  static Uri signUp = setUrls("/user/auth/signup");
  static Uri login = setUrls("/user/auth/login");
  static Uri verifyOtp = setUrls("/user/auth/verify-otp");
  static Uri socialLogin = setUrls("/user/auth/social-login");
  static Uri logOut = setUrls("/user/auth/logout");

  // -- Profile
  static Uri createProfile = setUrls("/user/profile");
  static Uri userProfile = setUrls("/user/profile");
  static Uri updateProfile = setUrls("/user/profile");
  static Uri privacyPolicy = setUrls("/user/cms/privacy-policy");
  static Uri termAndCondition = setUrls("/user/cms/terms-and-conditions");
  static Uri notification = setUrls("/user/notification");
  static Uri helpNSupport = setUrls("/user/profile/support");
  static Uri refundPolicy = setUrls("/user/cms/refund-policy-and-cancellation");
  static Uri deleteAllNotifications = setUrls("/user/notification");
  static Uri readAllNotifications = setUrls("/user/notification");

  //----- My Bookings
  static Uri activeOrders = setUrls("/user/booking/active");
  static Uri cancelledOrders = setUrls("/user/booking/cancelled");
  static Uri completedOrders = setUrls("/user/booking/completed");
  static Uri orderDetail = setUrls("/user/booking/");
  static Uri ratingAndReview = setUrls("/user/review");

  static Uri cancelOrder = setUrls("/user/booking/");
  static Uri getAllCities = setUrls("/user/tour/cities");
  static Uri topPicks = setUrls("/user/tour/top-picks");

  static cancelBookedOrder(String id) {
    cancelOrder = setUrls("/user/booking/$id");
  }

  // --------------------rohit ----
  static Uri getCategory = setUrls("/user/tour/category");
  static Uri getPopularTour = setUrls("/user/tour/popular?limit=3&category=");
  static Uri getTourDiscover = setUrls("/user/tour/discover?limit=5&page=1");
  static Uri getTourDetails = setUrls("/user/tour/");
  static Uri getTourPdf = setUrls("/user/tour/download/");
  static Uri addAndUpdateCart = setUrls("/user/cart/");
  static Uri checkOutCart = setUrls("/user/cart/");
  static Uri getAllCategories = setUrls("/user/tour/category/all");

  static Uri applyPromoCode = setUrls("/user/coupon/");
  static Uri removePromoCode = setUrls("/user/coupon/");

//--------------------rohit ----
  // setter function to set get Tour Details uri from parameter
  static setTourDetails(String id) {
    getTourDetails = setUrls("/user/tour/$id");
  }

  static setTourPdfId(String id) {
    getTourPdf = setUrls("/user/tour/download/$id");
  }

//-----------ashu----------------------
  static Uri getBookingCart = setUrls("/user/cart");
  static Uri filterallTour = setUrls("/user/tour");

  // -- Settings
}
