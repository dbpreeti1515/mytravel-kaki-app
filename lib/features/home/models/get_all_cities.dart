class GetAllCitiesModel {
  bool? status;
  String? message;
  List<GetCitiesData>? data;

  GetAllCitiesModel({this.status, this.message, this.data});

  GetAllCitiesModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <GetCitiesData>[];
      json['data'].forEach((v) {
        data!.add(new GetCitiesData.fromJson(v));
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

class GetCitiesData {
  String? sId;
  String? name;

  GetCitiesData({this.sId, this.name});

  GetCitiesData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['name'] = name;
    return data;
  }
}
