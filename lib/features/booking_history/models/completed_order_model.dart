class CompletedOrderModel {
  bool? status;
  String? message;
  List<CompletedOrderData>? data;

  CompletedOrderModel({this.status, this.message, this.data});

  CompletedOrderModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <CompletedOrderData>[];
      json['data'].forEach((v) {
        data!.add(CompletedOrderData.fromJson(v));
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

class CompletedOrderData {
  String? sId;
  String? tourId;
  String? title;
  String? image;
  double? averageRating;
  int? numberOfUsersRated;
  int? totalDurationDays;
  int? totalDurationNights;
  int? userRating;

  CompletedOrderData(
      {this.sId,
      this.tourId,
      this.title,
      this.image,
      this.averageRating,
      this.numberOfUsersRated,
      this.totalDurationDays,
      this.totalDurationNights,
      this.userRating});

  CompletedOrderData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    tourId = json['tourId'];
    title = json['title'];
    image = json['image'];
    averageRating = (json['averageRating'] as num?)?.toDouble();
    numberOfUsersRated = (json['numberOfUsersRated'] as num?)?.toInt();
    totalDurationDays = (json['totalDurationDays'] as num?)?.toInt();
    totalDurationNights = (json['totalDurationNights'] as num?)?.toInt();
    userRating = json['userRating'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['tourId'] = tourId;
    data['title'] = title;
    data['image'] = image;
    data['averageRating'] = averageRating;
    data['numberOfUsersRated'] = numberOfUsersRated;
    data['totalDurationDays'] = totalDurationDays;
    data['totalDurationNights'] = totalDurationNights;
    data['userRating'] = userRating;
    return data;
  }
}
