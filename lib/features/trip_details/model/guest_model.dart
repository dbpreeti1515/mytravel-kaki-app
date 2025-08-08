import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../utils/components/text/app_text.dart';
import '../../booking_history/models/booking_detail_model.dart';
import '../../booking_history/view/screen/booking_details_screen.dart';



class GuestForm extends StatelessWidget {
  final int index;
  final Guest guest;
  final Function onRemove;
  final Function(String, String, int) onUpdate;

  GuestForm({
    required this.index,
    required this.guest,
    required this.onRemove,
    required this.onUpdate,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Card(
      margin: EdgeInsets.only(bottom: height * 0.015),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.04, vertical: height * 0.015),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppTextPoppins(text : 'Traveler ${index + 1}', fontSize: width * 0.04, fontWeight: FontWeight.w600),
                IconButton(
                  icon: Icon(Icons.remove_circle_outline, color: Colors.red),
                  onPressed: () => onRemove(),
                ),
              ],
            ),
            // Name Field
            buildInputField(context, "Name",
                TextEditingController(text: guest.name),
              onChanged: (value) {
                onUpdate(value, guest.passportNumber!, guest.age!);
              },
              isReadOnly: false,
            ),
            SizedBox(height : height*0.02),
            // Password Field
            buildInputField(context, "Password Number",
              TextEditingController(text: guest.passportNumber),
              keyboardType: TextInputType.number,
              onChanged: (value) {
                onUpdate(guest.name!, '$value', guest.age!);
              },
              isReadOnly: false,
            ),
            SizedBox(height : height*0.02),
            // Age Field
            buildInputField(context, "Age",
              TextEditingController(text: guest.age.toString()),
              keyboardType: TextInputType.number,
              onChanged: (value) {
                onUpdate(guest.name!, guest.passportNumber!, int.parse(value));
              },
              isReadOnly: false,
            ),
          ],
        ),
      ),
    );
  }
}