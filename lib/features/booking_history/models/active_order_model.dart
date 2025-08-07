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
  String? freeCancellationMessage;
  int? adults;
  int? children;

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
    this.freeCancellationMessage,
    this.adults,
    this.children,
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
    freeCancellationMessage = json['freeCancellationMessage'];
    adults = (json['adults'] as num?)?.toInt();
    children = (json['children'] as num?)?.toInt();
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
    data['freeCancellationMessage'] = freeCancellationMessage;
    data['adults'] = adults;
    data['children'] = children;
    return data;
  }

  static ActiveOrderData empty() => ActiveOrderData();
}
