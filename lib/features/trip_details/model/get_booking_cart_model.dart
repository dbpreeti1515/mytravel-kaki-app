class GetBookingcart {
  bool? status;
  String? message;
  GetBookingcartData? data;

  GetBookingcart({this.status, this.message, this.data});

  GetBookingcart.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data =
        json['data'] != null ? GetBookingcartData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class GetBookingcartData {
  List<Guests>? guests;
  String? sId;
  String? travelCategory;
  int? numberOfUsersRated;
  int? averageRating;
  String? images;
  String? title;
  String? city;
  String? state;
  int? totalDurationDays;
  int? totalDurationNights;
  String? tourId;
  String? dateRange;
  String? total;
  String? subtotal;
  String? discountAmount;
  int? adults;
  int? children;
  String? freeCancellationMessage;
  String? couponCode;

  GetBookingcartData(
      {this.guests,
      this.sId,
      this.travelCategory,
      this.numberOfUsersRated,
      this.averageRating,
      this.images,
      this.title,
      this.city,
      this.state,
      this.totalDurationDays,
      this.totalDurationNights,
      this.tourId,
      this.dateRange,
      this.total,
      this.subtotal,
      this.discountAmount,
      this.adults,
      this.children,
      this.freeCancellationMessage,
      this.couponCode});

  GetBookingcartData.empty();

  GetBookingcartData.fromJson(Map<String, dynamic> json) {
    if (json['guests'] != null) {
      guests = <Guests>[];
      json['guests'].forEach((v) {
        guests!.add(new Guests.fromJson(v));
      });
    }
    sId = json['_id'];
    travelCategory = json['travelCategory'];
    numberOfUsersRated = json['numberOfUsersRated'];
    averageRating = json['averageRating'] is int
        ? json['averageRating']
        : (json['averageRating'] as double).toInt();
    images = json['images'];
    title = json['title'];
    city = json['city'];
    state = json['state'];
    totalDurationDays = json['totalDurationDays'];
    totalDurationNights = json['totalDurationNights'];
    tourId = json['tourId'];
    dateRange = json['dateRange'];
    total = json['total'];
    subtotal = json['subtotal'];
    discountAmount = json['discountAmount'];
    adults = json['adults'];
    children = json['children'];
    freeCancellationMessage = json['freeCancellationMessage'];
    couponCode = json['couponCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.guests != null) {
      data['guests'] = this.guests!.map((v) => v.toJson()).toList();
    }
    data['_id'] = this.sId;
    data['travelCategory'] = this.travelCategory;
    data['numberOfUsersRated'] = this.numberOfUsersRated;
    data['averageRating'] = this.averageRating;
    data['images'] = this.images;
    data['title'] = this.title;
    data['city'] = this.city;
    data['state'] = this.state;
    data['totalDurationDays'] = this.totalDurationDays;
    data['totalDurationNights'] = this.totalDurationNights;
    data['tourId'] = this.tourId;
    data['dateRange'] = this.dateRange;
    data['total'] = this.total;
    data['subtotal'] = this.subtotal;
    data['discountAmount'] = this.discountAmount;
    data['adults'] = this.adults;
    data['children'] = this.children;
    data['freeCancellationMessage'] = this.freeCancellationMessage;
    data['couponCode'] = this.couponCode;
    return data;
  }
}

class Guests {
  String? guestName;
  String? passportNumber;
  int? age;

  Guests({this.guestName, this.passportNumber, this.age});

  Guests.fromJson(Map<String, dynamic> json) {
    guestName = json['guestName'];
    passportNumber = json['passportNumber'];
    age = json['age'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['guestName'] = this.guestName;
    data['passportNumber'] = this.passportNumber;
    data['age'] = this.age;
    return data;
  }
}
