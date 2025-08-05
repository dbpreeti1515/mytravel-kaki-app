// class CancelOrderModel {
//   bool? status;
//   String? message;
//   List<CancelOrderData>? data;

//   CancelOrderModel({this.status, this.message, this.data});

//   CancelOrderModel.fromJson(Map<String, dynamic> json) {
//     status = json['status'];
//     message = json['message'];
//     if (json['data'] != null) {
//       data = <CancelOrderData>[];
//       json['data'].forEach((v) {
//         data!.add(CancelOrderData.fromJson(v));
//       });
//     }
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['status'] = status;
//     data['message'] = message;
//     if (this.data != null) {
//       data['data'] = this.data!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }

// class CancelOrderData {
//   String? sId;
//   String? tourId;
//   String? title;
//   String? image;
//   int? averageRating;
//   int? numberOfUsersRated;
//   int? totalDurationDays;
//   int? totalDurationNights;
//   String? cancelledOn;

//   CancelOrderData(
//       {this.sId,
//       this.tourId,
//       this.title,
//       this.image,
//       this.averageRating,
//       this.numberOfUsersRated,
//       this.totalDurationDays,
//       this.totalDurationNights,
//       this.cancelledOn});

//   CancelOrderData.fromJson(Map<String, dynamic> json) {
//     sId = json['_id'];
//     tourId = json['tourId'];
//     title = json['title'];
//     image = json['image'];
//     averageRating = json['averageRating'];
//     numberOfUsersRated = json['numberOfUsersRated'];
//     totalDurationDays = json['totalDurationDays'];
//     totalDurationNights = json['totalDurationNights'];
//     cancelledOn = json['cancelledOn'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['_id'] = sId;
//     data['tourId'] = tourId;
//     data['title'] = title;
//     data['image'] = image;
//     data['averageRating'] = averageRating;
//     data['numberOfUsersRated'] = numberOfUsersRated;
//     data['totalDurationDays'] = totalDurationDays;
//     data['totalDurationNights'] = totalDurationNights;
//     data['cancelledOn'] = cancelledOn;
//     return data;
//   }

//   static CancelOrderData empty() => CancelOrderData();
// }

class CancelOrderModel {
  bool? status;
  String? message;
  List<CancelOrderData>? data;

  CancelOrderModel({this.status, this.message, this.data});

  CancelOrderModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <CancelOrderData>[];
      json['data'].forEach((v) {
        data!.add(CancelOrderData.fromJson(v));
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

class CancelOrderData {
  String? sId;
  String? tourId;
  String? title;
  String? image;
  int? averageRating;
  int? numberOfUsersRated;
  int? totalDurationDays;
  int? totalDurationNights;
  String? cancelledOn;

  CancelOrderData(
      {this.sId,
      this.tourId,
      this.title,
      this.image,
      this.averageRating,
      this.numberOfUsersRated,
      this.totalDurationDays,
      this.totalDurationNights,
      this.cancelledOn});

  CancelOrderData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    tourId = json['tourId'];
    title = json['title'];
    image = json['image'];
    averageRating = json['averageRating'];
    numberOfUsersRated = json['numberOfUsersRated'];
    totalDurationDays = json['totalDurationDays'];
    totalDurationNights = json['totalDurationNights'];
    cancelledOn = json['cancelledOn'];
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
    data['cancelledOn'] = cancelledOn;
    return data;
  }

  static CancelOrderData empty() => CancelOrderData();
}
