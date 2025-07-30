class SignInOtpModel {
  bool? status;
  String? message;
  OtpVerifyData? data;

  SignInOtpModel({this.status, this.message, this.data});

  SignInOtpModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? OtpVerifyData.fromJson(json['data']) : null;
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

class OtpVerifyData {
  String? sId;
  String? email;
  bool? isVerified;
  bool? isFormComplete;
  bool? isPushNotificationEnabled;
  String? token;

  OtpVerifyData(
      {this.sId,
      this.email,
      this.isVerified,
      this.isFormComplete,
      this.isPushNotificationEnabled,
      this.token});

  OtpVerifyData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    email = json['email'];
    isVerified = json['isVerified'];
    isFormComplete = json['isFormComplete'];
    isPushNotificationEnabled = json['isPushNotificationEnabled'];
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['email'] = email;
    data['isVerified'] = isVerified;
    data['isFormComplete'] = isFormComplete;
    data['isPushNotificationEnabled'] = isPushNotificationEnabled;
    data['token'] = token;
    return data;
  }

  static OtpVerifyData empty() => OtpVerifyData();
}
