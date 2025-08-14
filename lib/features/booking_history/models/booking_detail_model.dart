class BookingDetailsModel {
  bool? status;
  String? message;
  BookingDetailsData? data;

  BookingDetailsModel({this.status, this.message, this.data});

  BookingDetailsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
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
  List<String>? images;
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

  BookingDetailsData({
    this.id,
    this.images,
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
  });

  BookingDetailsData.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    images = (json['images'] as List?)?.map((e) => e.toString()).toList();
    title = json['title'];
    hostedBy = json['hostedBy'];
    cancelledOn = json['cancelledOn'];
    bookedOn = json['bookedOn'];
    dateRange = json['dateRange'];
    orderId = json['orderId'];
    guests = (json['guests'] as List?)?.map((e) => Guest.fromJson(e)).toList();
    adults = json['adults'];
    children = json['children'];
    userReview = json['userReview'] != null
        ? UserReview.fromJson(json['userReview'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = <String, dynamic>{};
    dataMap['_id'] = id;
    dataMap['images'] = images;
    dataMap['title'] = title;
    dataMap['hostedBy'] = hostedBy;
    dataMap['cancelledOn'] = cancelledOn;
    dataMap['bookedOn'] = bookedOn;
    dataMap['dateRange'] = dateRange;
    dataMap['orderId'] = orderId;
    dataMap['guests'] = guests?.map((e) => e.toJson()).toList();
    dataMap['adults'] = adults;
    dataMap['children'] = children;
    dataMap['userReview'] = userReview?.toJson();
    return dataMap;
  }
}

class Guest {
  String? name;
  String? passportNumber;
  int? age;

  Guest({this.name, this.passportNumber, this.age});

  Guest.fromJson(Map<String, dynamic> json) {
    name = json['guestName'];
    passportNumber = json['passportNumber'];
    age = json['age'];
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
    review = json['review'];
    rating = json['rating'];
  }

  Map<String, dynamic> toJson() {
    return {
      'review': review,
      'rating': rating,
    };
  }
}
