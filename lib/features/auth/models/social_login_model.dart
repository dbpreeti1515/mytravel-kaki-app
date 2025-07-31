class SocialLoginModel {
  bool? status;
  String? message;
  SocialLoginData? data;

  SocialLoginModel({this.status, this.message, this.data});

  SocialLoginModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? SocialLoginData.fromJson(json['data']) : null;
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

class SocialLoginData {
  String? sId;
  String? email;
  String? name;
  bool? isVerified;
  bool? isFormComplete;
  bool? isPushNotificationEnabled;
  String? token;

  SocialLoginData(
      {this.sId,
      this.email,
      this.name,
      this.isVerified,
      this.isFormComplete,
      this.isPushNotificationEnabled,
      this.token});

  SocialLoginData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    email = json['email'];
    name = json['name'];
    isVerified = json['isVerified'];
    isFormComplete = json['isFormComplete'];
    isPushNotificationEnabled = json['isPushNotificationEnabled'];
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['email'] = email;
    data['name'] = name;
    data['isVerified'] = isVerified;
    data['isFormComplete'] = isFormComplete;
    data['isPushNotificationEnabled'] = isPushNotificationEnabled;
    data['token'] = token;
    return data;
  }

  static SocialLoginData empty() => SocialLoginData();
}
