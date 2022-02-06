import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/routes/paths.dart' as path;
import '../../../../core/shared_widgets/black_logo.dart';
import '../../../../core/shared_widgets/custom_textfield.dart';
import '../../../../core/shared_widgets/divider.dart';
import '../../../../core/shared_widgets/gap.dart';
import '../../../../core/utils/colors.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

import '../../../../core/utils/images.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  String _phoneEditingController = "";
  var passwordEditingController = TextEditingController();
  bool checkBoxValue = false;
  bool isPhoneValid = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Stack(
            children: [
             
              Positioned(
                right: 0,
                top: 100,
                child: SvgPicture.asset(welcomeSmallCircle),
              ),
              
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Gap(h: 2.h),
                  const BlackLogo(),
                  Gap(h: 4.h),
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      'Login',
                      textAlign: TextAlign.left,
                      style: Theme.of(context)
                          .textTheme
                          .displayMedium!
                          .copyWith(fontSize: 22.sp),
                    ),
                  ),
                  Gap(h: 4.h),
                  const CustomDivider(),
                  Gap(h: 6.h),
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        SizedBox(
                          width: 85.w,
                          child: IntlPhoneField(
                            textAlignVertical: TextAlignVertical.center,
                            decoration: InputDecoration(
                              focusColor: primaryColor,
                              border: const UnderlineInputBorder(),
                              label: Text("Mobile Number",
                                  style: Theme.of(context).textTheme.labelSmall),
                            ),
                            initialCountryCode: 'JO',
                            flagsButtonPadding: const EdgeInsets.all(4),
                            dropdownIconPosition: IconPosition.trailing,
                            flagsButtonMargin:
                                const EdgeInsets.only(right: 20, bottom: 0),
                            dropdownDecoration: BoxDecoration(
                              border: Border.all(color: black.withOpacity(0.4)),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            onChanged: (phone) {
                              // Handle phone number changes

                              setState(() {
                                try {
                                  isPhoneValid = phone.isValidNumber();
                                } catch (e) {}

                                _phoneEditingController = phone.completeNumber;
                              });
                            },
                          ),
                        ),
                        CustomTextField(
                          width: 85.5.w,
                          hintText: "Password",
                          validator: (v) => null,
                          isPassword: true,
                          textEditingController: passwordEditingController,
                          borderRadius: 4,
                        ),
                        Gap(
                          h: 2.h,
                        ),
                        Align(
                            alignment: Alignment.centerRight,
                            child: GestureDetector(
                              onTap: (){
                                context.push(path.forgotPassword);
                              },
                              child: Padding(
                                padding: EdgeInsets.only(right: 4.w),
                                child: Text("Forgot Password?",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall!
                                        .copyWith(color: grey.withOpacity(0.5),fontWeight: FontWeight.w600)),
                              ),
                            )),
                        Gap(
                          h: 5.h,
                        ),
                        CustomButton(
                          width: 60.w,
                          height: 8.h,
                          buttonText: "Login",
                          borderRadius: 12,
                          onPressed: onContinuePressed,
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  onContinuePressed() {
    if (!isPhoneValid || passwordEditingController.text.length < 6) {
      return;
    }
    context.go(path.home);
  }
}
