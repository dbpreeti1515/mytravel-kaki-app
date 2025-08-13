class UserProfileModel {
  bool? status;
  String? message;
  UserProfileData? data;

  UserProfileModel({this.status, this.message, this.data});

  UserProfileModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null
        ? new UserProfileData.fromJson(json['data'])
        : null;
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

class UserProfileData {
  String? sId;
  String? email;
  bool? isVerified;
  bool? isFormComplete;
  List<String>? travelExperienceCategories;
  bool? isPushNotificationEnabled;
  String? profilePhoto;
  bool? status;
  String? address;
  int? age;
  String? gender;
  String? icNumber;
  String? name;
  String? nationality;
  String? passportNumber;

  UserProfileData(
      {this.sId,
      this.email,
      this.isVerified,
      this.isFormComplete,
      this.travelExperienceCategories,
      this.isPushNotificationEnabled,
      this.profilePhoto,
      this.status,
      this.address,
      this.age,
      this.gender,
      this.icNumber,
      this.name,
      this.nationality,
      this.passportNumber});

  UserProfileData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    email = json['email'];
    isVerified = json['isVerified'];
    isFormComplete = json['isFormComplete'];
    travelExperienceCategories =
        json['travelExperienceCategories'].cast<String>();
    isPushNotificationEnabled = json['isPushNotificationEnabled'];
    profilePhoto = json['profilePhoto'];
    status = json['status'];
    address = json['address'];
    age = json['age'];
    gender = json['gender'];
    icNumber = json['icNumber'];
    name = json['name'];
    nationality = json['nationality'];
    passportNumber = json['passportNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['email'] = email;
    data['isVerified'] = isVerified;
    data['isFormComplete'] = isFormComplete;
    data['travelExperienceCategories'] = travelExperienceCategories;
    data['isPushNotificationEnabled'] = isPushNotificationEnabled;
    data['profilePhoto'] = profilePhoto;
    data['status'] = status;
    data['address'] = address;
    data['age'] = age;
    data['gender'] = gender;
    data['icNumber'] = icNumber;
    data['name'] = name;
    data['nationality'] = nationality;
    data['passportNumber'] = passportNumber;
    return data;
  }
}
