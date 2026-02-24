import 'package:flutter/material.dart';
import 'package:my_travel_kaki_app/features/booking_history/models/booking_detail_model.dart';
import 'package:my_travel_kaki_app/features/booking_history/view/widgets/expandable_guestcard.dart';
import 'package:flutter/services.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/validators/validators.dart';

class GuestForm extends StatefulWidget {
  final int index;
  final Guest guest;
  final Function onRemove;
  final Function(String, String, int?) onUpdate;

  const GuestForm({
    super.key,
    required this.index,
    required this.guest,
    required this.onRemove,
    required this.onUpdate,
  });

  @override
  State<GuestForm> createState() => _GuestFormState();
}

class _GuestFormState extends State<GuestForm> {
  late TextEditingController nameController;
  late TextEditingController passportController;
  late TextEditingController ageController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.guest.name);
    passportController =
        TextEditingController(text: widget.guest.passportNumber);
    ageController = TextEditingController(
      text: widget.guest.age != null && widget.guest.age != 0
          ? widget.guest.age.toString()
          : "",
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    passportController.dispose();
    ageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Card(
      margin: EdgeInsets.only(bottom: height * 0.015),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: width * 0.04, vertical: height * 0.015),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppTextPoppins(
                    text: 'Guest ${widget.index + 1}',
                    fontSize: width * 0.04,
                    fontWeight: FontWeight.w600),
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline,
                      color: Colors.red),
                  onPressed: () => widget.onRemove(),
                ),
              ],
            ),
            buildInputField(
              context,
              "Name",
              nameController,
              onChanged: (value) {
                widget.onUpdate(
                  value,
                  passportController.text,
                  int.tryParse(ageController.text) ?? 0,
                );
              },
              validator: Validator.validateName,
            ),
            SizedBox(height: height * 0.02),
            buildInputField(
              context,
              "Passport/IC Number",
              passportController,
              keyboardType: TextInputType.text,
              onChanged: (value) {
                widget.onUpdate(nameController.text, value,
                    int.tryParse(ageController.text) ?? 0);
              },
            ),
            SizedBox(height: height * 0.02),
            buildInputField(
              context,
              "Age",
              ageController,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              textInputAction: TextInputAction.done,
              showDoneSuffix: true,
              onChanged: (value) {
                widget.onUpdate(
                  nameController.text,
                  passportController.text,
                  value.isEmpty ? null : int.tryParse(value),
                );
              },
              validator: Validator.validateAge,
            ),
          ],
        ),
      ),
    );
  }
}
