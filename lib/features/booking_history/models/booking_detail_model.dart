class BookingDetailsModel {
  bool? status;
  String? message;
  BookingDetailsData? data;

  BookingDetailsModel({this.status, this.message, this.data});

  BookingDetailsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'] as bool?;
    message = json['message'] as String?;
    data =
        json['data'] != null ? BookingDetailsData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = <String, dynamic>{};
    dataMap['status'] = status;
    dataMap['message'] = message;
    if (data != null) {
      dataMap['data'] = data!.toJson();
    }
    return dataMap;
  }
}

class BookingDetailsData {
  String? id;
  String? image;
  String? title;
  String? hostedBy;
  String? cancelledOn;
  String? bookedOn;
  String? dateRange;
  String? orderId;
  List<Guest>? guests;
  int? adults;
  int? children;
  UserReview? userReview;
  String? refundStatus;
  bool? freeCancellation;
  String? freeCancellationMessage;

  String? policy;

  BookingDetailsData({
    this.id,
    this.image,
    this.title,
    this.hostedBy,
    this.cancelledOn,
    this.bookedOn,
    this.dateRange,
    this.orderId,
    this.guests,
    this.adults,
    this.children,
    this.userReview,
    this.refundStatus,
    this.freeCancellation,
    this.freeCancellationMessage,
    this.policy,
  });

  BookingDetailsData.fromJson(Map<String, dynamic> json) {
    id = json['_id'] as String?;
    image = json['tourImage'] as String?; // ✅ mapped correctly
    title = json['title'] as String?;
    hostedBy = json['hostedBy'] as String?;
    cancelledOn = (json['cancelledOn'] as String?)?.isEmpty == true
        ? null
        : json['cancelledOn'];
    bookedOn = json['bookedOn'] as String?;
    dateRange = json['dateRange'] as String?;
    orderId = json['orderId'] as String?;

    guests = (json['guests'] as List?)?.map((e) => Guest.fromJson(e)).toList();

    adults = (json['adults'] as num?)?.toInt();
    children = (json['children'] as num?)?.toInt();

    userReview =
        (json['userReview'] != null && (json['userReview'] as Map).isNotEmpty)
            ? UserReview.fromJson(json['userReview'])
            : null;

    refundStatus = json['refundStatus'] as String?;
    freeCancellation = json['freeCancellation'] as bool?;
    freeCancellationMessage = json['freeCancellationMessage'] as String?;

    policy = json['policy'] as String?;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = <String, dynamic>{};
    dataMap['_id'] = id;
    dataMap['tourImage'] = image;
    dataMap['title'] = title;
    dataMap['hostedBy'] = hostedBy;
    dataMap['cancelledOn'] = cancelledOn ?? "";
    dataMap['bookedOn'] = bookedOn;
    dataMap['dateRange'] = dateRange;
    dataMap['orderId'] = orderId;
    dataMap['guests'] = guests?.map((e) => e.toJson()).toList();
    dataMap['adults'] = adults;
    dataMap['children'] = children;
    dataMap['userReview'] = userReview?.toJson();
    dataMap['refundStatus'] = refundStatus;
    dataMap['freeCancellation'] = freeCancellation;
    dataMap['freeCancellationMessage'] = freeCancellationMessage;
    dataMap['policy'] = policy;
    return dataMap;
  }
}

class Guest {
  String? name;
  String? passportNumber;
  int? age;

  Guest({this.name, this.passportNumber, this.age});

  Guest.fromJson(Map<String, dynamic> json) {
    name = json['guestName'] as String?;
    passportNumber = json['passportNumber'] as String?;
    age = (json['age'] as num?)?.toInt();
  }

  Map<String, dynamic> toJson() {
    return {
      'guestName': name,
      'passportNumber': passportNumber,
      'age': age,
    };
  }
}

class UserReview {
  String? review;
  int? rating;

  UserReview({this.review, this.rating});

  UserReview.fromJson(Map<String, dynamic> json) {
    review = json['review'] as String?;
    rating = (json['rating'] as num?)?.toInt();
  }

  Map<String, dynamic> toJson() {
    return {
      'review': review,
      'rating': rating,
    };
  }
}
