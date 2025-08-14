class TopPicksModel {
  bool? status;
  String? message;
  List<TopPicksData>? data;

  TopPicksModel({this.status, this.message, this.data});

  TopPicksModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <TopPicksData>[];
      json['data'].forEach((v) {
        data!.add(TopPicksData.fromJson(v));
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

class TopPicksData {
  String? sId;
  String? name;
  String? image;
  int? bookingCount;

  TopPicksData({this.sId, this.name, this.image, this.bookingCount});

  TopPicksData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    image = json['image'];
    bookingCount = json['bookingCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['name'] = name;
    data['image'] = image;
    data['bookingCount'] = bookingCount;
    return data;
  }
}
