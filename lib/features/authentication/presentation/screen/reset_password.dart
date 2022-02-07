import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/routes/paths.dart' as path;
import '../../../../core/shared_widgets/custom_snack_bar.dart';
import '../../../../core/shared_widgets/custom_textfield.dart';
import '../../../../core/shared_widgets/divider.dart';
import '../../../../core/shared_widgets/gap.dart';
import '../../../../core/utils/colors.dart';

class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});

  @override
  _ResetPasswordState createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  var newPasswordController = TextEditingController();
  var confirmPasswordController = TextEditingController();
  bool checkBoxValue = false;
  bool isPhoneValid = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Gap(h: 6.h),
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.only(left: 8.w),
                  child: Text('Reset Password',
                      textAlign: TextAlign.left,
                      style: Theme.of(context)
                          .textTheme
                          .displayMedium!
                          .copyWith(fontWeight: FontWeight.bold)),
                ),
              ),
              const Gap(),
              const CustomDivider(),
              const Gap(),
              CustomTextField(
                width: 85.5.w,
                hintText: "Enter New Password",
                isPassword: true,
                validator: (v) => null,
                textEditingController: newPasswordController,
                borderRadius: 4,
              ),
              const Gap(),
              CustomTextField(
                width: 85.5.w,
                isPassword: true,
                hintText: "Confirm Password",
                validator: (v) => null,
                textEditingController: confirmPasswordController,
                borderRadius: 4,
              ),
              Gap(h: 4.h),
              CustomButton(
                width: 80.w,
                height: 7.h,
                buttonText: "Reset Password",
                borderRadius: 12,
                onPressed: onContinuePressed,
              ),
            ],
          ),
        ),
      ),
    );
  }

  onContinuePressed() {
    if (newPasswordController.text != confirmPasswordController.text) {
      showCustomSnackbar(context, "Passwords should be the same");
      return;
    }
    context.go(path.login);
  }
}
