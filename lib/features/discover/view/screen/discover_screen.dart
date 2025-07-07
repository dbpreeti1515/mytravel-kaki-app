import 'package:flutter/material.dart';
import 'package:my_travel_kaki_app/utils/components/appbar/app_appbar.dart';
import '../../../../utils/components/text/app_text.dart';
import '../../../../utils/constants/app_images.dart';
import '../../../home/widgets/travel_experience_card.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: PreferredSize(
          preferredSize: Size(width, height * 0.07),
          child: AppAppBar(
            title: 'Discover',
            isBackIcon: false,
          )),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.02),
              AppTextPoppins(text: 'New Experience', fontSize: height * 0.018, fontWeight: FontWeight.w600,),
              SizedBox(height: height * 0.04),
              TravelExperienceCard(
                imagePath: AppImages.dummyRafting,
                category: 'Water Activity',
                rating: 4.5,
                reviews: 780,
                title: 'Guided Kayaking Tour',
                location: 'New Zealand',
                duration: '6 Hours',
                pickup: 'Pickup Available',
                price: 30,
                width: double.infinity,
                height: 250,
              ),
              SizedBox(height: height * 0.02),
              TravelExperienceCard(
                imagePath: AppImages.dummyPlaceOne,
                category: 'Outdoor Adventures',
                rating: 4.8,
                reviews: 550,
                title: 'Exploring the Wonders of Sri Lanka',
                location: 'Sri Lanka',
                duration: '4 Days and 3 Night',
                price: 700,
                width: double.infinity,
                height: 250,
              ),
              SizedBox(height: height * 0.02),
              TravelExperienceCard(
                imagePath: AppImages.dummyPlaceTwo,
                category: 'Nature',
                rating: 4.6,
                reviews: 430,
                title: 'Alpine European Tour',
                location: 'Europe',
                duration: '12 Days',
                price: 2200,
                width: double.infinity,
                height: 250,
              ),
              SizedBox(height: height * 0.02),
              TravelExperienceCard(
                imagePath: AppImages.dummyPlaceThree,
                category: 'Nature',
                rating: 4.5,
                reviews: 800,
                title: 'Self-Guiding Hiking Tour',
                location: 'Austria',
                duration: '1 Week',
                price: 1500,
                width: double.infinity,
                height: 250,
              ),
              SizedBox(height: height * 0.02),
              TravelExperienceCard(
                imagePath: AppImages.dummyPlaceFour,
                category: 'Outdoor Adventures',
                rating: 4.6,
                reviews: 430,
                title: 'Provence Lavender Tours',
                location: 'France',
                duration: '1 Days',
                price: 60,
                width: double.infinity,
                height: 250,
              ),
            ],
          ),
        ),
      )
    );
  }
}
