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

  // static const String googleAddresUrl =
  //     'https://maps.googleapis.com/maps/api/place/autocomplete/json';
  // static const String kPLACES_API_KEY =
  //     'AIzaSyCx-cGRGxdiU0cYI0q5TdWvATXEsIXUYFY';

  final googleAPIUrl = "https://maps.googleapis.com/maps/api";
  static const String googleAddresUrl =
      'https://maps.googleapis.com/maps/api/place/autocomplete/json';

  static const String distanceMatrixUrl =
      "https://maps.googleapis.com/maps/api/distancematrix/json";

  // "https://maps.googleapis.com/maps/api/distancematrix/json?destinations=40.659569,-73.933783&origins=40.6655101,-73.89188969999998&key=YOUR_API_KEY_HERE";
  static const String kplacesApiKey = 'AIzaSyBAk_0ajt79misplo0srcLSWzjPnZSDRzQ';
  //  'AIzaSyCx-cGRGxdiU0cYI0q5TdWvATXEsIXUYFY';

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
  static Uri refundPolicy = setUrls("/user/cms/refund-policy");

  //----- My Bookings
  static Uri activeOrders = setUrls("/user/booking/active");
  static Uri cancelledOrders = setUrls("/user/booking/cancelled");
  static Uri completedOrders = setUrls("/user/booking/completed");
  static Uri orderDetail = setUrls("/user/booking/");
  static Uri ratingAndReview = setUrls("/user/review");

  static Uri register = setUrls("/api/auth/register");
  static Uri forgotPassword = setUrls("/api/auth/forgot-password");
  static Uri resetPassword = setUrls("/api/auth/reset-password");
  static Uri logout = setUrls("/api/auth/logout");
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
  static Uri filterallToure = setUrls("/user/tour");

  // -- Home
  static Uri getBanners = setUrls("/api/get-banners");
  static Uri getDashboardData = setUrls("/api/get-dashboard-data");

  // -- Search
  static Uri getSearchFilters = setUrls("/api/search-by-filter");
  static Uri getCategories = setUrls("/api/get-categories");
  static Uri getGenres = setUrls("/api/get-genres");
  static Uri getYears = setUrls("/api/get-years");

  // -- Wishlist
  static Uri getFavorites = setUrls("/api/user-favorite-data");

  // -- Video
  static Uri getVideo = setUrls("/api/get-video-player");
  static Uri getVideoDetails = setUrls("/api/get-video-details");
  static Uri getMoreLikeThis = setUrls("/api/get-more-like-this");
  static Uri getAvailableAudios = setUrls("/api/get-available-audios");
  static Uri getEpisodes = setUrls("/api/get-episodes");
  static Uri getTrailersAndMore = setUrls("/api/get-trailers-and-more");

  // -- Continue Watching
  static Uri getContinueWatching = setUrls("/api/get-continue-watching");
  static Uri addContinueWatching = setUrls("/api/add-continue-watching");

  // -- Faq
  static Uri getFaq = setUrls("/api/get-faqs");

  // -- Support
  static Uri postQuery = setUrls("/api/support");

  // -- Settings
  static Uri toggleNotification = setUrls("/api/notification-on-off");
  static Uri getWatchedList = setUrls("/api/get-watched-video");

  static Uri getPages = setUrls("/api/get-pages");

  // -- Payment
  static Uri createIntent = setUrls("/api/createIntent");

  // -- Subscription
  static Uri getSubscriptions = setUrls("/api/get-plans");
  static Uri addSubscription = setUrls("/api/add-subscription");

  // -- Reward
  static Uri getRefferals = setUrls("/api/get-referrals");
}
