class TourDetailModel {
  String? id;
  List<String>? images;
  String? title;
  String? travelCategory;
  String? state;
  String? city;
  int? totalDurationDays;
  int? totalDurationNights;
  String? about;
  List<String>? languages;
  String? hostedBy;
  List<String>? inclusion;
  List<String>? exclusion;
  List<Review>? reviews;
  List<Itinerary>? itinerary;
  double? averageRating;
  int? numberOfUsersRated;
  double? price;
  double? discountedPrice;
  List<AvailableSlot>? availableSlot;

  TourDetailModel({
    this.id,
    this.images,
    this.title,
    this.travelCategory,
    this.state,
    this.city,
    this.totalDurationDays,
    this.totalDurationNights,
    this.about,
    this.languages,
    this.hostedBy,
    this.inclusion,
    this.exclusion,
    this.reviews,
    this.itinerary,
    this.averageRating,
    this.numberOfUsersRated,
    this.price,
    this.discountedPrice,
    this.availableSlot,
  });

  factory TourDetailModel.fromJson(Map<String, dynamic> json) {
    return TourDetailModel(
      id: json['_id'] as String?,
      images:
          (json['images'] as List<dynamic>?)?.map((e) => e as String).toList(),
      title: json['title'] as String?,
      travelCategory: json['travelCategory'] as String?,
      state: json['state'] as String?,
      city: json['city'] as String?,
      totalDurationDays: json['totalDurationDays'] as int?,
      totalDurationNights: json['totalDurationNights'] as int?,
      about: json['about'] as String?,
      languages: (json['languages'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      hostedBy: json['hostedBy'] as String?,
      inclusion: (json['inclusion'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      exclusion: (json['exclusion'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      reviews: (json['reviews'] as List<dynamic>?)
          ?.map((e) => Review.fromJson(e as Map<String, dynamic>))
          .toList(),
      itinerary: (json['itinerary'] as List<dynamic>?)
          ?.map((e) => Itinerary.fromJson(e as Map<String, dynamic>))
          .toList(),
      averageRating: (json['averageRating'] as num?)?.toDouble(),
      numberOfUsersRated: json['numberOfUsersRated'] as int?,
      price: (json['price'] as num?)?.toDouble(),
      discountedPrice: (json['discountedPrice'] as num?)?.toDouble(),
      availableSlot: (json['availableSlot'] as List<dynamic>?)
          ?.map((e) => AvailableSlot.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'images': images,
      'title': title,
      'travelCategory': travelCategory,
      'state': state,
      'city': city,
      'totalDurationDays': totalDurationDays,
      'totalDurationNights': totalDurationNights,
      'about': about,
      'languages': languages,
      'hostedBy': hostedBy,
      'inclusion': inclusion,
      'exclusion': exclusion,
      'reviews': reviews?.map((e) => e.toJson()).toList(),
      'itinerary': itinerary?.map((e) => e.toJson()).toList(),
      'averageRating': averageRating,
      'numberOfUsersRated': numberOfUsersRated,
      'price': price,
      'discountedPrice': discountedPrice,
      'availableSlot': availableSlot?.map((e) => e.toJson()).toList(),
    };
  }
}

class Review {
  String? image;
  String? reviewerName;
  double? rating;
  String? message;
  String? addedAt;

  Review({
    this.image,
    this.reviewerName,
    this.rating,
    this.message,
    this.addedAt,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      image: json['image'] as String?,
      reviewerName: json['reviewerName'] as String?,
      rating: (json['rating'] as num?)?.toDouble(),
      message: json['message'] as String?,
      addedAt: json['addedAt'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'image': image,
      'reviewerName': reviewerName,
      'rating': rating,
      'message': message,
      'addedAt': addedAt,
    };
  }
}

class Itinerary {
  int? day;
  String? title;
  String? description;
  List<String>? meals;
  List<Activity>? activities;
  String? tips;

  Itinerary({
    this.day,
    this.title,
    this.description,
    this.meals,
    this.activities,
    this.tips,
  });

  factory Itinerary.fromJson(Map<String, dynamic> json) {
    return Itinerary(
      day: json['day'] as int?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      meals:
          (json['meals'] as List<dynamic>?)?.map((e) => e as String).toList(),
      activities: (json['activities'] as List<dynamic>?)
          ?.map((e) => Activity.fromJson(e as Map<String, dynamic>))
          .toList(),
      tips: json['tips'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'day': day,
      'title': title,
      'description': description,
      'meals': meals,
      'activities': activities?.map((e) => e.toJson()).toList(),
      'tips': tips,
    };
  }
}

class Activity {
  String? label;
  String? icon;
  List<String>? images;
  bool? ticketIncluded;
  String? note;

  Activity({
    this.label,
    this.icon,
    this.images,
    this.ticketIncluded,
    this.note,
  });

  factory Activity.fromJson(Map<String, dynamic> json) {
    return Activity(
      label: json['label'] as String?,
      icon: json['icon'] as String?,
      images:
          (json['images'] as List<dynamic>?)?.map((e) => e as String).toList(),
      ticketIncluded: json['ticketIncluded'] as bool?,
      note: json['note'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'label': label,
      'icon': icon,
      'images': images,
      'ticketIncluded': ticketIncluded,
      'note': note,
    };
  }
}

class AvailableSlot {
  String? id;
  String? date;
  int? totalSlots;
  int? bookedSlots;
  double? price;
  double? discountedPrice;
  String? reportingTime;
  String? departureTime;

  AvailableSlot({
    this.id,
    this.date,
    this.totalSlots,
    this.bookedSlots,
    this.price,
    this.discountedPrice,
    this.reportingTime,
    this.departureTime,
  });

  factory AvailableSlot.fromJson(Map<String, dynamic> json) {
    return AvailableSlot(
      id: json['_id'] as String?,
      date: json['date'] as String?,
      totalSlots: json['totalSlots'] as int?,
      bookedSlots: json['bookedSlots'] as int?,
      price: (json['price'] as num?)?.toDouble(),
      discountedPrice: (json['discountedPrice'] as num?)?.toDouble(),
      reportingTime: json['reportingTime'] as String?,
      departureTime: json['departureTime'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'date': date,
      'totalSlots': totalSlots,
      'bookedSlots': bookedSlots,
      'price': price,
      'discountedPrice': discountedPrice,
      'reportingTime': reportingTime,
      'departureTime': departureTime,
    };
  }
}
