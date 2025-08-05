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
  String? title;
  String? hostedBy;
  String? cancelledOn;
  String? bookedOn;
  String? dateRange;
  String? orderId;
  List<dynamic>? guests; // Could be more specific if structure known
  int? adults;
  int? children;
  Map<String, dynamic>? userReview; // Can be typed if structure is known

  BookingDetailsData({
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
    title = json['title'];
    hostedBy = json['hostedBy'];
    cancelledOn = json['cancelledOn'];
    bookedOn = json['bookedOn'];
    dateRange = json['dateRange'];
    orderId = json['orderId'];
    guests = json['guests'];
    adults = json['adults'];
    children = json['children'];
    userReview = json['userReview'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = <String, dynamic>{};
    dataMap['title'] = title;
    dataMap['hostedBy'] = hostedBy;
    dataMap['cancelledOn'] = cancelledOn;
    dataMap['bookedOn'] = bookedOn;
    dataMap['dateRange'] = dateRange;
    dataMap['orderId'] = orderId;
    dataMap['guests'] = guests;
    dataMap['adults'] = adults;
    dataMap['children'] = children;
    dataMap['userReview'] = userReview;
    return dataMap;
  }
}
