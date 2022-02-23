import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../core/shared_widgets/gap.dart';
import '../../../../core/utils/colors.dart';

class GetDirectionsButton extends StatelessWidget {
  GetDirectionsButton({super.key, this.onPressed});
  void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
          height: 5.h,
          width: 50.w,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12), color: primaryColor),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.arrow_forward, color: white),
                Gap(w: 2.w),
                Text("Get Directions",
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall!
                        .copyWith(fontWeight: FontWeight.bold, color: white))
              ],
            ),
          )),
    );
  }
}
