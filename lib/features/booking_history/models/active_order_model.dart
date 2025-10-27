class ActiveOrderModel {
  bool? status;
  String? message;
  List<ActiveOrderData>? data;

  ActiveOrderModel({this.status, this.message, this.data});

  ActiveOrderModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <ActiveOrderData>[];
      json['data'].forEach((v) {
        data!.add(ActiveOrderData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ActiveOrderData {
  String? sId;
  String? tourId;
  String? title;
  String? images;
  int? totalDurationDays;
  int? totalDurationNights;
  String? travelCategory;
  int? numberOfUsersRated;
  double? averageRating;
  String? dateRange;
  int? totalAmount; // ✅ Added
  String? freeCancellationMessage;
  int? adults;
  int? children;
  bool? freeCancellation;

  ActiveOrderData({
    this.sId,
    this.tourId,
    this.title,
    this.images,
    this.totalDurationDays,
    this.totalDurationNights,
    this.travelCategory,
    this.numberOfUsersRated,
    this.averageRating,
    this.dateRange,
    this.totalAmount,
    this.freeCancellationMessage,
    this.adults,
    this.children,
    this.freeCancellation,
  });

  ActiveOrderData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    tourId = json['tourId'];
    title = json['title'];
    images = json['images'];
    totalDurationDays = (json['totalDurationDays'] as num?)?.toInt();
    totalDurationNights = (json['totalDurationNights'] as num?)?.toInt();
    travelCategory = json['travelCategory'];
    numberOfUsersRated = (json['numberOfUsersRated'] as num?)?.toInt();
    averageRating = (json['averageRating'] as num?)?.toDouble();
    dateRange = json['dateRange'];
    totalAmount = (json['totalAmount'] as num?)?.toInt();
    freeCancellationMessage = json['freeCancellationMessage'];
    adults = (json['adults'] as num?)?.toInt();
    children = (json['children'] as num?)?.toInt();
    freeCancellation = json['freeCancellation'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['tourId'] = tourId;
    data['title'] = title;
    data['images'] = images;
    data['totalDurationDays'] = totalDurationDays;
    data['totalDurationNights'] = totalDurationNights;
    data['travelCategory'] = travelCategory;
    data['numberOfUsersRated'] = numberOfUsersRated;
    data['averageRating'] = averageRating;
    data['dateRange'] = dateRange;
    data['totalAmount'] = totalAmount; // ✅ Added
    data['freeCancellationMessage'] = freeCancellationMessage;
    data['adults'] = adults;
    data['children'] = children;
    data['freeCancellation'] = freeCancellation;
    return data;
  }

  static ActiveOrderData empty() => ActiveOrderData();
}
