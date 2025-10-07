class NotificationModel {
  bool? status;
  String? message;
  List<NotificationData>? data;

  NotificationModel({this.status, this.message, this.data});

  NotificationModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <NotificationData>[];
      json['data'].forEach((v) {
        data!.add(NotificationData.fromJson(v));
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

class NotificationData {
  String? id;
  String? userId;
  String? agentId;
  String? bookingId;
  String? title;
  String? message;
  bool? isRead;
  String? createdAt;
  int? v;

  NotificationData({
    this.id,
    this.userId,
    this.agentId,
    this.bookingId,
    this.title,
    this.message,
    this.isRead,
    this.createdAt,
    this.v,
  });

  NotificationData.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    userId = json['userId'];
    agentId = json['agentId'];
    bookingId = json['bookingId'];
    title = json['title'];
    message = json['message'];
    isRead = json['isRead'];
    createdAt = json['createdAt'];
    v = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['userId'] = userId;
    data['agentId'] = agentId;
    data['bookingId'] = bookingId;
    data['title'] = title;
    data['message'] = message;
    data['isRead'] = isRead;
    data['createdAt'] = createdAt;
    data['__v'] = v;
    return data;
  }

  static NotificationData empty() => NotificationData();
}
