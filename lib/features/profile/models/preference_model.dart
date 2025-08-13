class PreferenceModel {
  bool? status;
  String? message;
  List<PreferenceData>? data;

  PreferenceModel({this.status, this.message, this.data});

  PreferenceModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <PreferenceData>[];
      json['data'].forEach((v) {
        data!.add(PreferenceData.fromJson(v));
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

class PreferenceData {
  String? sId;
  String? name;
  String? image;

  PreferenceData({this.sId, this.name, this.image});

  PreferenceData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['name'] = name;
    data['image'] = image;
    return data;
  }

  static PreferenceData empty() => PreferenceData();
}
