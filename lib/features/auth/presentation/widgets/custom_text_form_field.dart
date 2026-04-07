import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:e_learning_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class CustomTextFormField extends StatefulWidget {
  // ✅ StatefulWidget
  const CustomTextFormField({
    super.key,
    required this.hintText,
    required this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.controller,
    this.isPassword = false, // ✅ بتحددي لو الـ field ده باسوورد
  });

  final String hintText;
  final Icon prefixIcon;
  final String? Function(String?)? validator;
  final Icon? suffixIcon;
  final TextEditingController? controller;
  final bool isPassword; // ✅

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool _obscureText = true; // ✅ الباسوورد مخفي في الأول

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: AppColors.primaryColor,
      controller: widget.controller,
      validator: widget.validator,
      obscureText: widget.isPassword ? _obscureText : false, // ✅
      decoration: InputDecoration(
        prefixIcon: widget.prefixIcon,
        // ✅ لو isPassword بيظهر أيقون العين
        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(
                  _obscureText
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: Color(0xff6B7280),
                ),
                onPressed: () {
                  setState(() {
                    _obscureText = !_obscureText; // ✅ بتبدل بين إظهار وإخفاء
                  });
                },
              )
            : widget.suffixIcon,
        hintText: widget.hintText,
        hintStyle: AppTextStyles.s16w400gr(),
        filled: true,
        fillColor: AppColors.secondaryColor,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Color(0xffD9E1F2)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.primaryColor),
        ),
      ),
    );
  }
}

// import 'package:e_learning_app/core/constants/app_colors.dart';
// import 'package:e_learning_app/core/theme/app_text_styles.dart';
// import 'package:flutter/material.dart';

// class CustomTextFormField extends StatelessWidget {
//   const CustomTextFormField({
//     super.key,
//     required this.hintText,
//     required this.prefixIcon,
//     this.suffixIcon,
//     this.validator,
//     this.controller,
//   });
//   final String hintText;
//   final Icon prefixIcon;
//   final String? Function(String?)? validator;
//   final Icon? suffixIcon;
//   final TextEditingController? controller;

//   @override
//   Widget build(BuildContext context) {
//     return TextFormField(
//       cursorColor: AppColors.primaryColor,
//       controller: controller,
//       validator: validator,
//       decoration: InputDecoration(
//         suffixIcon: suffixIcon,
//         prefixIcon: prefixIcon,
//         hintText: hintText,
//         hintStyle: AppTextStyles.s16w400gr(),
//         filled: true,
//         fillColor: AppColors.secondaryColor,
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: Color(0xffD9E1F2)),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: AppColors.primaryColor),
//         ),
//         // border: OutlineInputBorder(
//         //   borderRadius: BorderRadius.circular(12),
//         //   borderSide: BorderSide(color: AppColors.secondaryColor),
//         // ),
//       ),
//     );
//   }
// }
