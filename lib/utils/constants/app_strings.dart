class AppStrings {
  // -- Onboarding Screen
  static const String onboardingTitle1 = "Welcome to Smart Ride!";
  static const String onboardingTitle2 = "Drive & Earn Rewards";
  static const String onboardingTitle3 = "Find Your Perfect Ride";

  static const String onboardingSubtitle1 =
      "Whether you're a driver or a rider, our app makes it easy to connect and travel together.";
  static const String onboardingSubtitle2 =
      "Become a driver, customize routes, manage requests in real-time, earn & redeem rewards - all in one place.";
  static const String onboardingSubtitle3 =
      "Find your perfect ride, track it live, and enjoy a safe journey with real-time updates and emergency help.";

  // -- Authentication Headings
  static const String loginSubTitle =
      "Discover Limitless Choices and Unmatched Convenience.";

  static const String forgetPasswordTitle = "Forget password";
  static const String forgetPasswordSubTitle =
      "Enter your registered email address to receive a link to create a new password.";
  static const String changeYourPasswordTitle = "Password Reset Email Sent";
  static const String changeYourPasswordSubTitle =
      "Your Account Security is Our Priority! We've Sent You a Secure Link to Safely Change Your Password and Keep Your Account Protected.";
  static const String confirmEmail = "Verify your email address!";
  static const String confirmEmailSubTitle =
      "Congratulations! Your Account Awaits: Verify Your Email we will Auto Redirect you to next screen to Start Exploring and Experience the app.";
  static const String emailNotReceivedMessage =
      "Didn’t get the email? Check your junk/spam or resend it.";
  static const String yourAccountCreatedTitle =
      "Your account successfully created!";
  static const String yourAccountCreatedSubTitle =
      "Welcome to Your Ultimate Shopping Destination: Your Account is Created, Unleash the Joy of Seamless Online Shopping!";

  // -- Ride Request Dialog
  static const String rideRequestTitle = "Ride Request Sent!";
  static const String rideRequestMessage =
      "Thank you for using Smart Ride! Your ride request has been sent to the driver. You will receive a notification once the driver accepts or declines your request.";

  // -- Cancel Ride Dialog
  static const String cancelRideTitle = "Cancel Ride Request";
  static const String cancelRifeSubtitle =
      "Are you sure you want to cancel the ride request?";
  static const String cancelRideMessage =
      "We're sorry to hear you want to cancel your ride. Please confirm your cancellation.";

  // -- Rating Done Dialog
  static const String ratingDoneTitle = "Rating Submitted!";
  static const String ratingDoneSubtitle =
      "Thank you for submitting your rating.";
  static const String ratingDoneMessage =
      "Thank you for submitting your rating. Your feedback helps us improve our services.";

  // -- Profile Update Dialog
  static const String profileUpdateTitle = "Update Your Profile";
  static const String profileUpdateMessage =
      "To ensure a smooth booking experience, please update your profile with the following information.";

  // -- Vehicle Verification Request Sent Dialog
  static const String vehicleVerificationTitle = "Vehicle Verification";
  static const String vehicleVerificationMessage =
      "Thank you for submitting your vehicle verification request. You will receive a notification once your vehicle is verified.";

  // -- Ride Pusblished Successfully Dialog
  static const String ridePublishedTitle = "Ride Published Successfully!";
  static const String ridePublishedMessage =
      "Your ride has been successfully published and is now available for riders to book. You will be notified when a rider requests a ride. Ensure your contact information is up-to-date to facilitate smooth communication.";

  // -- Driver Cancel Ride Dialog
  static const String driverCancelRideTitle = "Cancel Ride";
  static const String driverCancelRideSubtitle =
      "Are you sure you want to cancel this ride?";
  static const String driverCancelRideMessage =
      "Canceling this ride will notify the passengers and they will need to find an alternative ride. Please provide a reason for cancellation.";

  // -- Ride Completed Successfully Dialog
  static const String rideCompletedTitle = "Congratulations!";
  static const String rideCompletedSubtitle =
      "You've earned rewards for completing your ride.";
  static const String rideCompletedMessage =
      "Thank you for completing your ride! You've earned reward points as a token of appreciation for your service.";

  // -- Driver Reject Ride Dialog
  static const String driverRejectRideTitle = "Reject Ride Request";
  static const String driverRejectRideSubtitle =
      "Are you sure you want to reject this ride request?";
  static const String driverRejectRideMessage =
      "Rejecting this ride request will notify the rider and they will need to find an alternative ride. Please provide a reason for rejection.";

  // -- Rate your Driver Dialog
  static const String rateDriverTitle = "Rate Your Driver";
  static const String rateDriverMessage =
      "Your ride with Michael Johnson has been completed. Please rate your experience to help us improve.";

  // -- Ride Request Accepted Dialog
  static const String rideRequestAcceptedTitle = "Ride Request Accepted!";
  static const String rideRequestAcceptedMessage =
      "Your ride request has been accepted by the driver.";

  // -- New Ride Request Dialog
  static const String newRideRequestTitle = "New Ride Request!";
  static const String newRideRequestMessage =
      "A Rider Has Requested a Ride with You on Smart Ride! Please Accept or Reject the Request.";

  // -- Account Deactivated Dialog
  static const String accountDeactivatedTitle = "Delete or Deactivate Account";
  static const String accountDeactivatedMessage =
      "Are you sure you want to delete or deactivate your account? This action cannot be undone.";

  // -- Cancle Ride Screen
  static const String cancleRideHeading =
      "Are you sure you want to cancel the ride? Please select the reason for cancellation.";

  // -- Report Driver Long Heading
  static const String reportDriverSubHeading =
      "Please provide details about the driver's behavior or the reason for reporting the driver.";

  // -- Report Sub Heading
  static const String reportSubHeading =
      "Please provide details about the issue you are facing.";

  // -- Reward Sub Heading
  static const String rewardSubHeading =
      "Earn rewards by completing rides and redeem them for exciting offers and discounts.";

  // -- No Internet Connection
  static const String noInternetMessage =
      "You are currently offline. Please check your internet connection and try again.";
  static const String noInternetTitle = "No Internet Connection";
  static const String noInternetSubTitle =
      "You are currently offline. Please check your internet connection and try again.";

  static const String markRideMissed =
      "You have marked this pickup as missed. Please provide a reason for not picking up the rider.";

  static final vechileMetaData = {
    "carMetaData": {
      "amenities": [
        "Air Conditioning",
        "Leather Seats",
        "Sunroof",
        "Bluetooth",
        "Backup Camera"
      ],
      "anwb": [
        "Roadside Assistance",
        "Vehicle Inspection",
        "Tire Service",
        "Battery Replacement",
        "Fuel Delivery"
      ],
      "brands": [
        {
          "name": "BMW",
          "models": ["3 Series", "5 Series", "X5", "M4", "i8"]
        },
        {
          "name": "Mercedes-Benz",
          "models": ["C-Class", "E-Class", "GLE", "A-Class", "S-Class"]
        },
        {
          "name": "Audi",
          "models": ["A4", "Q7", "A6", "Q5", "R8"]
        },
        {
          "name": "Toyota",
          "models": ["Corolla", "Camry", "Land Cruiser", "RAV4", "Prius"]
        },
        {
          "name": "Ford",
          "models": ["Mustang", "F-150", "Explorer", "Edge", "Fusion"]
        }
      ],
      "colors": ["Black", "White", "Red", "Blue", "Silver", "Gray"],
      "restrictions": [
        "No Smoking",
        "Pet-Free",
        "Maximum Mileage: 200,000 km",
        "Only for personal use",
        "Driver must be over 21 years old"
      ]
    }
  };
}
