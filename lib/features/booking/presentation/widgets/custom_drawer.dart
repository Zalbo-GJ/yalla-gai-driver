import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:yalla_gai_driver/core/shared_widgets/custom_button.dart';

import '../../../../core/routes/paths.dart';
import '../../../../core/shared_widgets/gap.dart';
import '../../../../core/utils/colors.dart';
import '../../../../core/utils/images.dart';

class CustomDrawer extends StatelessWidget {
  CustomDrawer({super.key});

  final List<String> icons = [
    profileIcon,
    notificationIcon,
    accountTypeIcon,
    requestsIcon,
    offersIcon,
    paymentIcon,
    // securityIcon,
    settingIcon,
    shareIconOutlined,
    suggestionsIcon,
    emergencyContactIcon,
    supervisorIcon
  ];
  final List<String> paths = [
    editProfile,
    notification,
    accountType,
    requests,
    offers,
    wallet,
    // security,
    setting,
    connectUs,
    suggestionsAndComplaints,
    emergencyContact,
    supervisor
  ];
  final List<String> titles = [
    "Profile",
    "Notifications",
    "Account Type",
    "Requests",
    "Offers",
    "Payment",
    // "Security",
    "Settings",
    "Connect Us",
    "Suggestions & Complaints",
    "Emergency Contact",
    "Supervisor"
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
        width: MediaQuery.of(context).size.width - 40.w,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.only(
              topRight: Radius.circular(4), bottomRight: Radius.circular(4)),
          boxShadow: [
            BoxShadow(
              color: black.withOpacity(0.3), // Shadow color
              spreadRadius: 3, // Spread radius
              blurRadius: 6, // Blur radius
              offset: const Offset(0, 3), // Offset from the container
            ),
          ],
        ),
        margin: const EdgeInsets.symmetric(vertical: 50),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
          child: Drawer(
              backgroundColor: white,
              child: SingleChildScrollView(
                  child: Column(children: [
                Gap(h: 3.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Gap(w: 6.w),
                    GestureDetector(
                        onTap: () {
                          try {
                            context.pop();
                          } catch (e) {}
                        },
                        child: const Icon(Icons.arrow_back_ios)),
                    Gap(w: 12.w),
                    Text("Profile",
                        style: Theme.of(context).textTheme.bodyLarge)
                  ],
                ),
                Gap(h: 3.h),
                Stack(children: [
                  Container(
                    width: 70, // adjust the width as per your requirement
                    height: 70, // adjust the height as per your requirement
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: black.withOpacity(0.2),
                        width: 2,
                      ),
                    ),
                    child: const CircleAvatar(
                        maxRadius: 80,
                        backgroundColor: Colors.white,
                        backgroundImage: AssetImage(
                          onboardingImageThree,
                        )),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: InkWell(
                      onTap: () {
                        context.push(editProfile);
                      },
                      child: Center(child: SvgPicture.asset(profileEditIcon)),
                    ),
                  ),
                ]),
                Gap(h: 2.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(crownIcon),
                    Gap(
                      w: 10,
                    ),
                    Text("Daniel Austin",
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium!
                            .copyWith(fontWeight: FontWeight.w600)),
                  ],
                ),
                Gap(h: 1.h),
                Text("+1 (555) 123-4567",
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        fontWeight: FontWeight.w600,
                        color: black.withOpacity(0.4))),
                Gap(h: 1.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 5),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Icon(Icons.star, size: 15, color: primaryColor),
                          Gap(
                            w: 5,
                          ),
                          Text(
                            '4.8',
                            style: TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Gap(h: 3.h),
                Center(
                  child: FractionallySizedBox(
                    widthFactor: 0.8,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              'Car Type :',
                              style: Theme.of(context)
                                  .textTheme
                                  .displayLarge!
                                  .copyWith(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500),
                              textAlign: TextAlign.start,
                            ),
                            Gap(
                              w: 3.w,
                            ),
                            Text(
                              'Swift Car',
                              overflow: TextOverflow.clip,
                              style: Theme.of(context)
                                  .textTheme
                                  .displayLarge!
                                  .copyWith(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: primaryColor),
                              textAlign: TextAlign.start,
                            )
                          ],
                        ),
                        Gap(
                          h: 2.h,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              'Plate No :',
                              style: Theme.of(context)
                                  .textTheme
                                  .displayLarge!
                                  .copyWith(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500),
                              textAlign: TextAlign.start,
                            ),
                            Gap(
                              w: 3.w,
                            ),
                            Text(
                              'HSQ 4736 XK',
                              overflow: TextOverflow.clip,
                              style: Theme.of(context)
                                  .textTheme
                                  .displayLarge!
                                  .copyWith(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400),
                              textAlign: TextAlign.start,
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ),
                Gap(
                  h: 3.h,
                ),
                GestureDetector(
                    onTap: () {
                      context.push(wallet);
                    },
                    child: SvgPicture.asset(myWallet)),
                Gap(h: 3.h),
                FractionallySizedBox(widthFactor: 0.7, child: Divider()),
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Column(
                    children: List.generate(icons.length, (index) {
                      return ListTile(
                        leading: SvgPicture.asset(
                          icons[index],
                          width: 20,
                          height: 20,
                        ),
                        title: Text(titles[index],
                            style: Theme.of(context).textTheme.bodySmall),
                        trailing:
                            const Icon(Icons.arrow_forward_ios_sharp, size: 15),
                        onTap: () {
                          context.push(paths[index]);
                        },
                      );
                    }),
                  ),
                ),
                Gap(
                  h: 5.h,
                ),
                Center(
                  child: FractionallySizedBox(
                    widthFactor: 0.9,
                    child: CustomButton(
                      buttonText: 'Passenger Mode',
                      borderRadius: 10,
                      onPressed: () {},
                    ),
                  ),
                ),
                Gap()
              ]))
              // Drawer content
              ),
        ));
  }
}
