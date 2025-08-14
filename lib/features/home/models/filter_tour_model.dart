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
        data!.add(new FilterTourModelDetails.fromJson(v));
      });
    }
    pagination = json['pagination'] != null
        ? new Pagination.fromJson(json['pagination'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (this.pagination != null) {
      data['pagination'] = this.pagination!.toJson();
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['images'] = this.images;
    data['title'] = this.title;
    data['travelCategory'] = this.travelCategory;
    data['state'] = this.state;
    data['city'] = this.city;
    data['price'] = this.price;
    data['discountedPrice'] = this.discountedPrice;
    data['averageRating'] = this.averageRating;
    data['numberOfUsersRated'] = this.numberOfUsersRated;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['currentPage'] = this.currentPage;
    data['totalPages'] = this.totalPages;
    data['totalTours'] = this.totalTours;
    return data;
  }
}
