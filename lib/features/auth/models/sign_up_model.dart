class SignUpModel {
  bool? status;
  String? message;
  SignUpData? data;

  SignUpModel({this.status, this.message, this.data});

  SignUpModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? SignUpData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class SignUpData {
  String? sId;
  String? email;
  bool? isVerified;
  bool? isFormComplete;
  bool? isPushNotificationEnabled;

  SignUpData(
      {this.sId,
      this.email,
      this.isVerified,
      this.isFormComplete,
      this.isPushNotificationEnabled});

  SignUpData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    email = json['email'];
    isVerified = json['isVerified'];
    isFormComplete = json['isFormComplete'];
    isPushNotificationEnabled = json['isPushNotificationEnabled'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['email'] = email;
    data['isVerified'] = isVerified;
    data['isFormComplete'] = isFormComplete;
    data['isPushNotificationEnabled'] = isPushNotificationEnabled;
    return data;
  }

  static SignUpData empty() => SignUpData();
}
