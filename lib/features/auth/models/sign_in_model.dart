class SignInModel {
  bool? status;
  String? message;
  SignInData? data;

  SignInModel({this.status, this.message, this.data});

  SignInModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? SignInData.fromJson(json['data']) : null;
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

class SignInData {
  String? sId;
  String? email;
  bool? isVerified;
  bool? isFormComplete;
  bool? ispushNamedNotificationEnabled;
  String? token;

  SignInData(
      {this.sId,
      this.email,
      this.isVerified,
      this.isFormComplete,
      this.ispushNamedNotificationEnabled,
      this.token});

  SignInData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    email = json['email'];
    isVerified = json['isVerified'];
    isFormComplete = json['isFormComplete'];
    ispushNamedNotificationEnabled = json['ispushNamedNotificationEnabled'];
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['email'] = email;
    data['isVerified'] = isVerified;
    data['isFormComplete'] = isFormComplete;
    data['ispushNamedNotificationEnabled'] = ispushNamedNotificationEnabled;
    data['token'] = token;
    return data;
  }

  static SignInData empty() => SignInData();
}
