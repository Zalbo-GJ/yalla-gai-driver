import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:yalla_gai_driver/core/routes/paths.dart' as path;
import 'package:yalla_gai_driver/core/utils/images.dart';

import '../../../../core/shared_widgets/gap.dart';
import '../../../../core/utils/colors.dart';
import 'ride_history_detail_card.dart';

class UnavailableView extends StatelessWidget {
  const UnavailableView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.0),
        ),
        height: MediaQuery.sizeOf(context).height * 0.7,
        width: MediaQuery.sizeOf(context).width,
        child: Column(
          children: [
            const Gap(),
            const Gap(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  width: 23.h,
                  height: 30.w,
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(walletIcon, color: white),
                          Gap(w: 4.w),
                          Text("Balance",
                              style: Theme.of(context)
                                  .textTheme
                                  .displayLarge!
                                  .copyWith(color: white, fontSize: 22)),
                        ],
                      ),
                      const Divider(indent: 4, endIndent: 4, color: white),
                      Text("400 JOD",
                          style: Theme.of(context)
                              .textTheme
                              .displayLarge!
                              .copyWith(color: white, fontSize: 22)),
                    ],
                  ),
                ),
                InkWell(
                  onTap: () {
                    context.push(path.walletTopUp);
                  },
                  child: Container(
                    height: 60,
                    width: 60,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.0),
                      border: Border.all(color: black.withOpacity(0.1)),
                    ),
                    child: const Center(
                      child: Icon(Icons.add, size: 30),
                    ),
                  ),
                )
              ],
            ),
            const Gap(),
            RideHistoryCard(
              firstWidget: SvgPicture.asset(acceptedRequestIcon),
              text: "Accetped Requests",
              trailingWidget: Text("94 %",
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall!
                      .copyWith(fontWeight: FontWeight.bold, color: primaryColor)),
            ),
            RideHistoryCard(
              firstWidget: const Icon(
                Icons.access_time_filled_outlined,
                color: Colors.blue,
              ),
              text: "Working Hours",
              trailingWidget: Text("18 Hrs",
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall!
                      .copyWith(fontWeight: FontWeight.bold, color: primaryColor)),
            ),
            RideHistoryCard(
              firstWidget: SvgPicture.asset(pathLocationIcon),
              text: "Number of Trips",
              trailingWidget: Text("243",
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall!
                      .copyWith(fontWeight: FontWeight.bold, color: primaryColor),),
            ),
            RideHistoryCard(
              firstWidget: SvgPicture.asset(rejectedRequestIcon),
              text: "Rejected Requests",
              trailingWidget: Text("50",
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall!
                      .copyWith(fontWeight: FontWeight.bold, color: primaryColor)),
            ),
          ],
        ));
  }
}
