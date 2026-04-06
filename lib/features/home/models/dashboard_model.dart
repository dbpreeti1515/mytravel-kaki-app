import 'package:my_travel_kaki_app/features/home/models/discover_tour_model.dart';

class CategoryNameModel {
  String? id;
  String? name;
  String? image;
  bool? activate = false;

  CategoryNameModel({this.id, this.name, this.image, this.activate});

  CategoryNameModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['name'] = name;
    data['image'] = image;
    return data;
  }
}

class PopularTourResponseModel {
  bool? status;
  String? message;
  List<PopularTourModel>? data;
  Pagination? pagination;

  PopularTourResponseModel({
    this.status,
    this.message,
    this.data,
    this.pagination,
  });

  PopularTourResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];

    if (json['data'] != null) {
      data = <PopularTourModel>[];
      json['data'].forEach((v) {
        data!.add(PopularTourModel.fromJson(v));
      });
    }

    pagination = json['pagination'] != null
        ? Pagination.fromJson(json['pagination'])
        : null;
  }
}

class PopularTourModel {
  String? id;
  String? images;
  String? title;
  int? totalDurationDays;
  int? totalDurationNights;
  String? city;
  String? state;
  double? averageRating;
  int? numberOfUsersRated;
  double? price;
  double? discountedPrice;
  String? travelCategory;

  PopularTourModel({
    this.id,
    this.images,
    this.title,
    this.totalDurationDays,
    this.totalDurationNights,
    this.city,
    this.state,
    this.averageRating,
    this.numberOfUsersRated,
    this.price,
    this.discountedPrice,
    this.travelCategory,
  });

  PopularTourModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    images = json['images'];
    title = json['title'];
    totalDurationDays = json['totalDurationDays'];
    totalDurationNights = json['totalDurationNights'];
    city = json['city'];
    state = json['state'];

    // ✅ Safe double conversion
    averageRating = (json['averageRating'] as num?)?.toDouble();

    numberOfUsersRated = json['numberOfUsersRated'];

    // ✅ FIXED (important)
    price = (json['price'] as num?)?.toDouble();
    discountedPrice = (json['discountedPrice'] as num?)?.toDouble();

    travelCategory = json['travelCategory'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['images'] = images;
    data['title'] = title;
    data['totalDurationDays'] = totalDurationDays;
    data['totalDurationNights'] = totalDurationNights;
    data['city'] = city;
    data['state'] = state;
    data['averageRating'] = averageRating;
    data['numberOfUsersRated'] = numberOfUsersRated;
    data['price'] = price;
    data['discountedPrice'] = discountedPrice;
    data['travelCategory'] = travelCategory;
    return data;
  }
}
