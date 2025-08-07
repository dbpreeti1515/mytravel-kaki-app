import 'dart:ffi';

import 'package:get/get_rx/src/rx_types/rx_types.dart';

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
  int? price;
  int? discountedPrice;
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
    averageRating = json['averageRating'].toDouble();
    numberOfUsersRated = json['numberOfUsersRated'];
    price = json['price'];
    discountedPrice = json['discountedPrice'];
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