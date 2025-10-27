// class PromoCodeModel {
//   final bool? status;
//   final String? message;
//   final PromoCodeData? data;

//   PromoCodeModel({
//     this.status,
//     this.message,
//     this.data,
//   });

//   factory PromoCodeModel.fromJson(Map<String, dynamic> json) {
//     return PromoCodeModel(
//       status: json['status'] as bool?,
//       message: json['message'] as String?,
//       data: json['data'] != null ? PromoCodeData.fromJson(json['data']) : null,
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'status': status,
//       'message': message,
//       'data': data?.toJson(),
//     };
//   }
// }

// class PromoCodeData {
//   final List<dynamic>? guests;
//   final String? id;
//   final String? travelCategory;
//   final int? numberOfUsersRated;
//   final double? averageRating;
//   final String? images;
//   final String? title;
//   final String? state;
//   final int? totalDurationDays;
//   final int? totalDurationNights;
//   final String? tourId;
//   final String? dateRange;
//   final String? total;
//   final String? subtotal;
//   final String? discountAmount;
//   final int? adults;
//   final int? children;
//   final String? freeCancellationMessage;
//   final String? couponCode;

//   PromoCodeData({
//     this.guests,
//     this.id,
//     this.travelCategory,
//     this.numberOfUsersRated,
//     this.averageRating,
//     this.images,
//     this.title,
//     this.state,
//     this.totalDurationDays,
//     this.totalDurationNights,
//     this.tourId,
//     this.dateRange,
//     this.total,
//     this.subtotal,
//     this.discountAmount,
//     this.adults,
//     this.children,
//     this.freeCancellationMessage,
//     this.couponCode,
//   });

//   factory PromoCodeData.fromJson(Map<String, dynamic> json) {
//     return PromoCodeData(
//       guests: json['guests'] != null ? List<dynamic>.from(json['guests']) : [],
//       id: json['_id'] as String?,
//       travelCategory: json['travelCategory'] as String?,
//       numberOfUsersRated: json['numberOfUsersRated'] as int?,
//       averageRating: (json['averageRating'] as num?)?.toDouble(),
//       images: json['images'] as String?,
//       title: json['title'] as String?,
//       state: json['state'] as String?,
//       totalDurationDays: json['totalDurationDays'] as int?,
//       totalDurationNights: json['totalDurationNights'] as int?,
//       tourId: json['tourId'] as String?,
//       dateRange: json['dateRange'] as String?,
//       total: json['total'] as String?,
//       subtotal: json['subtotal'] as String?,
//       discountAmount: json['discountAmount'] as String?,
//       adults: json['adults'] as int?,
//       children: json['children'] as int?,
//       freeCancellationMessage: json['freeCancellationMessage'] as String?,
//       couponCode: json['couponCode'] as String?,
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'guests': guests,
//       '_id': id,
//       'travelCategory': travelCategory,
//       'numberOfUsersRated': numberOfUsersRated,
//       'averageRating': averageRating,
//       'images': images,
//       'title': title,
//       'state': state,
//       'totalDurationDays': totalDurationDays,
//       'totalDurationNights': totalDurationNights,
//       'tourId': tourId,
//       'dateRange': dateRange,
//       'total': total,
//       'subtotal': subtotal,
//       'discountAmount': discountAmount,
//       'adults': adults,
//       'children': children,
//       'freeCancellationMessage': freeCancellationMessage,
//       'couponCode': couponCode,
//     };
//   }
// }
