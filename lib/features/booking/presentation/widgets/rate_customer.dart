import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:yalla_gai_driver/features/booking/presentation/widgets/custom_divider.dart';

import '../../../../core/routes/paths.dart' as path;
import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/shared_widgets/gap.dart';
import '../../../../core/utils/colors.dart';
import 'star_rating.dart';

class RateCustomer extends StatelessWidget {
  const RateCustomer({super.key});

  @override
  Widget build(BuildContext context) {
    var textTheme = Theme.of(context).textTheme;
    return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
              width: 85.w,
              padding: EdgeInsets.all(5.w),
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: black.withOpacity(0.25),
                    spreadRadius: 0,
                    blurRadius: 4,
                    offset: const Offset(
                        0, 4), // changes the position of the shadow
                  ),
                  BoxShadow(
                    color: black.withOpacity(0.25),
                    spreadRadius: 0,
                    blurRadius: 4,
                    offset: const Offset(
                        0, 4), // changes the position of the shadow
                  ),
                ],
                color: white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(children: [
                Text(
                  "Rate Customer",
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const CustomDivider(),
                const Gap(),
                Container(
                  height: 116,
                  width: 355,
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color: primaryColorDark.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const CircleAvatar(
                            minRadius: 30,
                            maxRadius: 30,
                            backgroundImage: NetworkImage(
                                "https://www.crushpixel.com/big-static7/preview4/car-driver-125899.jpg"),
                            backgroundColor: grey,
                          ),
                          Gap(w: 3.w),
                          Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("Jhon doe",
                                    style: textTheme.bodySmall!
                                        .copyWith(fontWeight: FontWeight.bold)),
                                Gap(h: 1.h),
                                Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      const Icon(Icons.star,
                                          color: primaryColor),
                                      Gap(w: 2.w),
                                      Text("4.5",
                                          style: textTheme.bodySmall!.copyWith(
                                              fontWeight: FontWeight.bold))
                                    ]),
                              ])
                        ],
                      ),
                      Container(
                        height: 49,
                        width: 96,
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          color: primaryColorDark,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Text(
                            '0.02 JOD',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall!
                                .copyWith(
                                    fontWeight: FontWeight.bold, color: white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Gap(),
                StarRating(),
                const Gap(),
                const Gap(),
                CustomButton(
                  height: 5.h,
                  buttonText: 'Rate Customer',
                  borderRadius: 12,
                  onPressed: () {
                    context.push(path.home);
                  },
                )
              ]))
        ]);
  }
}
