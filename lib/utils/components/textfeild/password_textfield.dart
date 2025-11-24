import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_sizes.dart';

class PasswordTextFeild extends StatefulWidget {
  final TextEditingController controller;
  //final String labelText;
  final String? hintText;
  final IconData? prefixIcon;
  final FocusNode? focusNode;
  final Key? fromKey;
  final Function(String)? onSubmit;
  final String? Function(String?)? validator;

  const PasswordTextFeild({
    super.key,
    required this.controller,
    // required this.labelText,
    this.hintText,
    this.validator,
    this.focusNode,
    this.onSubmit,
    this.prefixIcon,
    this.fromKey,
  });

  @override
  State<PasswordTextFeild> createState() => _PasswordTextFeildState();
}

class _PasswordTextFeildState extends State<PasswordTextFeild> {
  bool _passVisibility = true;
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    UnderlineInputBorder underlineBorder = UnderlineInputBorder(
      borderSide: BorderSide(
        width: width * 0.0035,
        color: AppColors.black.withAlpha((0.8 * 255).round()),
      ),
    );

    return Semantics(
      label: widget.hintText,
      child: TextFormField(
        onTapOutside: (event) => FocusScope.of(context).unfocus(),
        controller: widget.controller,
        cursorColor: Colors.black,
        cursorHeight: height * 0.028,
        maxLines: 1,
        key: widget.fromKey,
        obscureText: _passVisibility,
        // autofocus: false,
        //  textInputAction: TextInputAction.done,
        keyboardType: TextInputType.visiblePassword,
        textAlign: TextAlign.start,
        style: TextStyle(
          color: Colors.black,
          fontSize: width * 0.035,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          //  alignLabelWithHint: true,
          contentPadding: EdgeInsets.symmetric(
            horizontal: width * 0.02,
            vertical: height * 0.02,
          ),
          focusColor: Colors.black,
          hintText: widget.hintText,
          hintStyle: TextStyle(
            fontSize: AppSizer.fontSize13,
            color: AppColors.black.withAlpha((0.6 * 255).round()),
            fontWeight: FontWeight.w500,
          ),
          fillColor: AppColors.white,
          filled: true,
          border: underlineBorder,
          enabledBorder: underlineBorder,
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(
              color: Colors.yellow,
              width: width * 0.004,
            ),
          ),
          errorBorder: UnderlineInputBorder(
            borderSide: BorderSide(
              color: AppColors.redColor,
              width: width * 0.004,
            ),
          ),
          suffixIcon: IconButton(
            icon: _passVisibility
                ? Semantics(
                    button: true,
                    label: 'Hide Password',
                    hint: 'tap',
                    child: Icon(
                      Iconsax.eye_copy,
                      color: AppColors.black.withAlpha((0.5 * 255).round()),
                    ),
                  )
                : Semantics(
                    button: true,
                    label: 'Show Password',
                    hint: 'tap',
                    child: Icon(
                      Iconsax.eye_slash_copy,
                      color: AppColors.black.withAlpha((0.6 * 255).round()),
                    ),
                  ),
            onPressed: () {
              _passVisibility = !_passVisibility;
              setState(() {});
            },
          ),
        ),
        validator: widget.validator,
        focusNode: widget.focusNode,
        onFieldSubmitted: widget.onSubmit,
      ),
    );
  }
}
