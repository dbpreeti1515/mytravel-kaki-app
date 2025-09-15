class DiscoverTourModel {
  bool? status;
  String? message;
  List<DiscoverTourData>? data;
  Pagination? pagination;

  DiscoverTourModel({this.status, this.message, this.data, this.pagination});

  factory DiscoverTourModel.fromJson(Map<String, dynamic> json) {
    return DiscoverTourModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((item) => DiscoverTourData.fromJson(item))
          .toList(),
      pagination: json['pagination'] != null
          ? Pagination.fromJson(json['pagination'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': data?.map((e) => e.toJson()).toList(),
      'pagination': pagination?.toJson(),
    };
  }
}

class DiscoverTourData {
  String? id;
  List<String>? images;
  String? title;
  String? travelCategory;
  String? state;
  String? city;
  int? totalDurationDays;
  int? totalDurationNights;
  double? averageRating;
  int? numberOfUsersRated;
  double? price;
  double? discountedPrice;

  DiscoverTourData({
    this.id,
    this.images,
    this.title,
    this.travelCategory,
    this.state,
    this.city,
    this.totalDurationDays,
    this.totalDurationNights,
    this.averageRating,
    this.numberOfUsersRated,
    this.price,
    this.discountedPrice,
  });

  factory DiscoverTourData.fromJson(Map<String, dynamic> json) {
    return DiscoverTourData(
      id: json['_id'] as String?,
      images: json['images'] != null
          ? (json['images'] is List
              ? List<String>.from(json['images'])
              : [json['images'].toString()]) // ✅ handle string & list both
          : [],
      title: json['title'] as String?,
      travelCategory: json['travelCategory'] as String?,
      state: json['state'] as String?,
      city: json['city'] as String?,
      totalDurationDays: json['totalDurationDays'] as int?,
      totalDurationNights: json['totalDurationNights'] as int?,
      averageRating: (json['averageRating'] as num?)?.toDouble(),
      numberOfUsersRated: json['numberOfUsersRated'] as int?,
      price: (json['price'] as num?)?.toDouble(),
      discountedPrice: (json['discountedPrice'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'images': images,
      'title': title,
      'travelCategory': travelCategory,
      'state': state,
      'city': city,
      'totalDurationDays': totalDurationDays,
      'totalDurationNights': totalDurationNights,
      'averageRating': averageRating,
      'numberOfUsersRated': numberOfUsersRated,
      'price': price,
      'discountedPrice': discountedPrice,
    };
  }
}

class Pagination {
  int? currentPage;
  int? totalPages;
  int? totalTours;

  Pagination({this.currentPage, this.totalPages, this.totalTours});

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      currentPage: json['currentPage'] as int?,
      totalPages: json['totalPages'] as int?,
      totalTours: json['totalTours'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'currentPage': currentPage,
      'totalPages': totalPages,
      'totalTours': totalTours,
    };
  }
}
