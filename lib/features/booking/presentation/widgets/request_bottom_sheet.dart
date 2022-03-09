import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:yalla_gai_driver/core/routes/paths.dart' as path;
import 'package:yalla_gai_driver/core/utils/colors.dart';

import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/shared_widgets/custom_divider.dart';
import '../../../../core/shared_widgets/gap.dart';
import 'pick_and_drop_points.dart';
import 'vertical_dotted_line.dart';

class RequestBottomSheet extends StatefulWidget {
  const RequestBottomSheet({Key? key}) : super(key: key);

  @override
  _RequestBottomSheetState createState() => _RequestBottomSheetState();
}

class _RequestBottomSheetState extends State<RequestBottomSheet> {
  int countdown = 20;
  Color textColor = primaryColor;
  bool accepted = false;

  @override
  void initState() {
    super.initState();
    startCountdown();
  }

  void startCountdown() {
    Timer.periodic(const Duration(seconds: 1), (timer) {
      if (countdown > 0) {
        setState(() {
          countdown--;
          if (countdown <= 5) {
            textColor = Colors.red;
          }
        });
      } else {
        timer.cancel();
        if (!accepted) context.pop();
      }
    });
  }

  String formatSeconds(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;

    String minutesStr = minutes.toString().padLeft(2, '0');
    String secondsStr = remainingSeconds.toString().padLeft(2, '0');

    return '$minutesStr:$secondsStr';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.4,
      width: MediaQuery.of(context).size.width,
      decoration:
          BoxDecoration(color: white, borderRadius: BorderRadius.circular(20)),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Gap(w: 6.w),
            Row(
              children: [
                Gap(w: 6.w),
                Icon(Icons.timer, color: textColor),
                Gap(w: 2.w),
                Text(
                  formatSeconds(countdown),
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        color: textColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                ),
                Gap(w: 10.w),
                Text(
                  "New Request",
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium!
                      .copyWith(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),
            const Gap(h: 6),
            const CustomDivider(),
            const Gap(h: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(
                  "Emily Brown",
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge!
                      .copyWith(fontWeight: FontWeight.bold, fontSize: 17),
                ),
                Container(
                  height: 20,
                  width: 1,
                  color: Colors.black.withOpacity(0.1),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    const Icon(Icons.access_time_filled, size: 30),
                    Gap(w: 2.w),
                    Text(
                      "Now",
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium!
                          .copyWith(fontWeight: FontWeight.w600, fontSize: 15),
                    ),
                  ],
                ),
                Container(
                  height: 20,
                  width: 1,
                  color: Colors.black.withOpacity(0.1),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    const Icon(Icons.money, size: 30),
                    Gap(w: 2.w),
                    Text(
                      "Cash",
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium!
                          .copyWith(fontWeight: FontWeight.w600, fontSize: 15),
                    ),
                  ],
                ),
              ],
            ),
            const Gap(h: 6),
            const CustomDivider(),
            const Gap(h: 6),
            pickAndDropPoints(
              context,
              "2-98/3, Palestine, Israel,540003,Andhra",
              "2-98/3, Palestine, Israel,540003,Andhra",
              13.5.w,
            ),
            Gap(h: 3.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                CustomButton(
                  width: 34.w,
                  height: 5.h,
                  buttonText: "Reject",
                  borderRadius: 14,
                  borderOnly: true,
                  onPressed: () {
                    context.pop();
                  },
                ),
                CustomButton(
                  width: 34.w,
                  height: 5.h,
                  buttonText: "Accept",
                  borderRadius: 14,
                  onPressed: () {
                    context.push(path.acceptRide);
                    setState(() {
                      accepted = true;
                    });
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
