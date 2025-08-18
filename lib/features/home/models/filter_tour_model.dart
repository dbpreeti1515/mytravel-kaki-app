class FilterTourModel {
  bool? status;
  String? message;
  List<FilterTourModelDetails>? data;
  Pagination? pagination;

  FilterTourModel({this.status, this.message, this.data, this.pagination});

  FilterTourModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <FilterTourModelDetails>[];
      json['data'].forEach((v) {
        data!.add(FilterTourModelDetails.fromJson(v));
      });
    }
    pagination = json['pagination'] != null
        ? Pagination.fromJson(json['pagination'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (pagination != null) {
      data['pagination'] = pagination!.toJson();
    }
    return data;
  }
}

class FilterTourModelDetails {
  String? sId;
  String? images;
  String? title;
  String? travelCategory;
  String? state;
  String? city;
  int? price;
  int? discountedPrice;
  double? averageRating;
  int? numberOfUsersRated;

  FilterTourModelDetails(
      {this.sId,
      this.images,
      this.title,
      this.travelCategory,
      this.state,
      this.city,
      this.price,
      this.discountedPrice,
      this.averageRating,
      this.numberOfUsersRated});

  FilterTourModelDetails.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    images = json['images'];
    title = json['title'];
    travelCategory = json['travelCategory'];
    state = json['state'];
    city = json['city'];
    price = (json['price'] is int)
        ? (json['price'] as int)
        : (json['price']?.toInt() ?? 0);
    discountedPrice = (json['discountedPrice'] is int)
        ? (json['discountedPrice'] as int)
        : (json['discountedPrice']?.toInt() ?? 0);
    averageRating = (json['averageRating'] != null)
        ? (json['averageRating'] as num).toDouble()
        : null;
    numberOfUsersRated = json['numberOfUsersRated'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['images'] = images;
    data['title'] = title;
    data['travelCategory'] = travelCategory;
    data['state'] = state;
    data['city'] = city;
    data['price'] = price;
    data['discountedPrice'] = discountedPrice;
    data['averageRating'] = averageRating;
    data['numberOfUsersRated'] = numberOfUsersRated;
    return data;
  }
}

class Pagination {
  int? currentPage;
  int? totalPages;
  int? totalTours;

  Pagination({this.currentPage, this.totalPages, this.totalTours});

  Pagination.fromJson(Map<String, dynamic> json) {
    currentPage = json['currentPage'];
    totalPages = json['totalPages'];
    totalTours = json['totalTours'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['currentPage'] = currentPage;
    data['totalPages'] = totalPages;
    data['totalTours'] = totalTours;
    return data;
  }
}
