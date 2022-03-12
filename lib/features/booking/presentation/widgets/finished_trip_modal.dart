import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:yalla_gai_driver/core/shared_widgets/dialog_holder.dart';
import 'package:yalla_gai_driver/core/utils/colors.dart';
import 'package:yalla_gai_driver/core/utils/images.dart';

import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/shared_widgets/custom_divider.dart';
import '../../../../core/shared_widgets/gap.dart';
import 'rate_customer.dart';

class TripFinisedModal extends StatelessWidget {
  const TripFinisedModal({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        height: MediaQuery.sizeOf(context).height * 0.4,
        child: SingleChildScrollView(
          child: Column(children: [
            const Gap(),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    SvgPicture.asset(checkedImage),
                    Gap(w: 2.w),
                    SizedBox(
                        width: MediaQuery.sizeOf(context).width * 0.7,
                        child: Text(
                            "Congratulations you've successfully completed the trip",
                            style:
                                Theme.of(context).textTheme.bodySmall!.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ))),
                  ]),
            ),
            CustomDivider(
              indent: 10.w,
            ),
            const Gap(),
            Container(
              height: 116,
              width: 255,
              decoration: BoxDecoration(
                color: primaryColorDark.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  '0.02 JOD',
                  style: Theme.of(context)
                      .textTheme
                      .displayLarge!
                      .copyWith(fontWeight: FontWeight.bold, fontSize: 30),
                ),
              ),
            ),
            const Gap(),
            const Gap(),
            CustomButton(
                height: 5.h,
                buttonText: "Done",
                borderRadius: 12,
                onPressed: () {
                  showCustomDialog(context, RateCustomer());
                })
          ]),
        ));
  }
}
