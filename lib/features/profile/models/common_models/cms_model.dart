class CMSModel {
  bool? status;
  String? message;
  String? data; // HTML string content

  CMSModel({this.status, this.message, this.data});

  factory CMSModel.fromJson(Map<String, dynamic> json) {
    return CMSModel(
      status: json['status'],
      message: json['message'],
      data: json['data'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': data,
    };
  }

  @override
  String toString() {
    return 'CMSModel(status: $status, message: $message, data: $data)';
  }
}
