// -- Enum for HTTP Method --
enum HttpMethod { get, post, put, delete, patch }

// -- Enum for Vehicle Status --
enum VehicleStatusEnum { empty, pending, rejected, verified }

// -- Ride Status
enum RideStatusEnum {
  published,
  begin,
  completed,
  canceled,
  // reviewed,
}

// -- Rider Ride Status
enum RiderRideStatusEnum {
  pending,
  accepted,
  rejected, // -- Managed Driver
  arrived, // -- Managed Driver
  missed, // -- Managed Driver
  picked, // -- Managed by User
  completed, // -- Managed Driver
  cancelled, // -- Managed by User
  // reviewed,
}

enum AccountStatus { active, inactive, deleted }

enum SnackbarType { success, error, warning, info }

enum PassengerSlotStatus {
  missied,
  available,
  booked,
  arrived,
  pickedUp,
  cancelled,
  rejected,
  waiting,
  completed
}
