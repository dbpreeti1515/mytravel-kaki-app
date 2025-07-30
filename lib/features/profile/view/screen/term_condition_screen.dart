import 'package:flutter/material.dart';
import '../../../../utils/components/appbar/app_appbar.dart';
class TermsAndConditionsScreen extends StatelessWidget {
  const TermsAndConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery
        .of(context)
        .size
        .height;
    final double width = MediaQuery
        .of(context)
        .size
        .width;
    return Scaffold(
      appBar: PreferredSize(
          preferredSize: Size(width, height * 0.065),
          child: AppAppBar(
            title: 'Terms & Conditions',
          )),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sectionTitle("Lorem ipsum dolor sit amet consectetur."),
            sectionBody(
              "Tell us egestas vulputate enim risus auctor. At pellentesque integer eget aliquam molestie at tincidunt et tellus. "
                  "Amet nibh massa nunc felis massa urna feugiat tincidunt pellentesque. Faucibus sapien ac tristique aliquet est. "
                  "Proin imperdiet sed id nullam turpis et pretium. "
                  "Magnis lacinia commodo malesuada nulla pulvinar. Et condimentum aliquam vitae commodo turpis vulputate molestie. "
                  "Lacus ullamcorper elementum adipiscing amet. "
                  "Mi leo pharetra et nullam amet dui sed vel urna. Id ultrices leo ac mauris sagittis nec libero erat vitae. "
                  "Omare sem arcu et posuere netus.",
            ),
            const SizedBox(height: 24),
            sectionTitle("Consequat elit amet ullamcorper cras nunc elit"),
            sectionBody(
              "eleifend tristique lectus. Mollis quis habitant netus et mi. Feugiat lacinia venenatis hac id eget nunc consequat. "
                  "Sed non pulvinar tincidunt semper odio felis. Pellentesque adipiscing est felis consectetur sollicitudin. "
                  "Enim non faucibus odio aenean. Pellentesque dictum vel gravida feugiat nec proin. "
                  "Tellus felis dolor euismod quisque amet quis est consectetur. "
                  "Nunc hac viverra ultrices in pharetra. "
                  "Facilisis elementum et fermentum viverra fermentum dignissim nascetur risus egestas. "
                  "Enim porta pretium mi ipsum morbi. Diam erat in vulputate purus amet in. Vitae mi quis amet sodales amet orci sit. "
                  "Dolor dignissim tincidunt ut fermentum nisi at id",
            ),
          ],
        ),
      ),
    );
  }

  Widget sectionTitle(String text) {
    return Text(
      text,
      style: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 16,
      ),
    );
  }

  Widget sectionBody(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          height: 1.6,
        ),
      ),
    );
  }
}