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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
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
        guests!.add(Guests.fromJson(v));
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
    final Map<String, dynamic> data = <String, dynamic>{};
    if (guests != null) {
      data['guests'] = guests!.map((v) => v.toJson()).toList();
    }
    data['_id'] = sId;
    data['travelCategory'] = travelCategory;
    data['numberOfUsersRated'] = numberOfUsersRated;
    data['averageRating'] = averageRating;
    data['images'] = images;
    data['title'] = title;
    data['city'] = city;
    data['state'] = state;
    data['totalDurationDays'] = totalDurationDays;
    data['totalDurationNights'] = totalDurationNights;
    data['tourId'] = tourId;
    data['dateRange'] = dateRange;
    data['total'] = total;
    data['subtotal'] = subtotal;
    data['discountAmount'] = discountAmount;
    data['adults'] = adults;
    data['children'] = children;
    data['freeCancellationMessage'] = freeCancellationMessage;
    data['couponCode'] = couponCode;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['guestName'] = guestName;
    data['passportNumber'] = passportNumber;
    data['age'] = age;
    return data;
  }
}
