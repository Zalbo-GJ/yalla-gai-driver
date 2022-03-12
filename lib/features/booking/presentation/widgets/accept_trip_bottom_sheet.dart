import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:yalla_gai_driver/core/utils/colors.dart';

import '../../../../core/routes/paths.dart' as path;
import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/shared_widgets/custom_divider.dart';
import '../../../../core/shared_widgets/gap.dart';
import '../../../../core/utils/launch_google_maps.dart';
import '../../../../core/utils/phone_url_luncher.dart';
import '../../domain/entity/ride_request.dart';
import 'circle_button_with_icon.dart';
import 'get_directions.dart';
import 'swipe_button.dart';

class AcceptTripBottomSheet extends StatefulWidget {
  RideRequest rideRequest;

  AcceptTripBottomSheet({Key? key, required this.rideRequest})
      : super(key: key);

  @override
  _AcceptTripBottomSheetState createState() => _AcceptTripBottomSheetState();
}

class _AcceptTripBottomSheetState extends State<AcceptTripBottomSheet> {
  bool startButtonOn = false;
  bool cancelButtonOn = true;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return tripNotStartedWidget();
  }

  Widget tripNotStartedWidget() {
    var textTheme = Theme.of(context).textTheme;
    return Container(
      height: MediaQuery.of(context).size.height * 0.32,
      width: MediaQuery.of(context).size.width,
      decoration:
          BoxDecoration(color: white, borderRadius: BorderRadius.circular(20)),
      child: SingleChildScrollView(
        child: Column(children: [
          Gap(w: 6.w),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const CircleAvatar(
                    minRadius: 25,
                    maxRadius: 25,
                    backgroundImage: NetworkImage(
                        "https://www.crushpixel.com/big-static7/preview4/car-driver-125899.jpg"),
                    backgroundColor: grey,
                  ),
                  Gap(w: 3.w),
                  Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Jhon doe",
                            style: textTheme.bodySmall!
                                .copyWith(fontWeight: FontWeight.bold)),
                        Gap(h: 1.h),
                        Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              const Icon(Icons.star, color: primaryColor),
                              Gap(w: 2.w),
                              Text("4.5",
                                  style: textTheme.bodySmall!
                                      .copyWith(fontWeight: FontWeight.bold))
                            ]),
                      ])
                ],
              ),
              Container(height: 40, color: black.withOpacity(0.1), width: 1),
              Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
                CircleButton(
                    icon: Icons.phone_in_talk_sharp,
                    backgroundColor: primaryColor,
                    size: 45,
                    onTap: () {
                      callPhoneNumber("251961088592");
                    }),
                Gap(w: 4.w),
                CircleButton(
                    icon: Icons.message_outlined,
                    backgroundColor: secondaryColor,
                    size: 45,
                    onTap: () {
                      context.push(path.chat);
                    }),
                Gap(w: 4.w),
                if (cancelButtonOn)
                  CircleButton(
                      icon: Icons.cancel_outlined,
                      backgroundColor: Colors.red,
                      size: 45,
                      onTap: () {
                        context.push(path.home);
                      }),
              ])
            ],
          ),
          const Gap(),
          const CustomDivider(),
          const Gap(),
          GetDirectionsButton(onPressed: () {
            launchGoogleMapsApp(widget.rideRequest.userPickUpLocation.latitude,
                widget.rideRequest.userPickUpLocation.longitude);
          }),
          const Gap(),
          const Gap(),
          !startButtonOn
              ? SizedBox(
                  width: 85.5.w,
                  child: CustomSwipeButton(
                      onSwipe: () {
                        setState(() {
                          startButtonOn = true;
                        });
                      },
                      text: "Swipe Right"),
                )
              : CustomButton(
                  buttonText: "Start Trip",
                  borderRadius: 12,
                  onPressed: () {
                    setState(() {
                      cancelButtonOn = false;
                      context.push(path.tripStarted);
                    });
                  },
                )
        ]),
      ),
    );
  }
}
