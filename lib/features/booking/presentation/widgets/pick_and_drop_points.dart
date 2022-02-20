import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/shared_widgets/gap.dart';
import 'vertical_dotted_line.dart';

import '../../../../core/utils/colors.dart';

pickAndDropPoints(context, String startLocation, String destinationLocation,
    double? hPadding) {
  return Column(
    children: [
      SizedBox(
        width: MediaQuery.sizeOf(context).width * 0.8,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
                width: 30,
                height: 30,
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                    color: primaryColor,
                    border: Border.all(
                      color: primaryColor,
                    ),
                    borderRadius: BorderRadius.circular(57)),
                child: Center(
                    child: Text("A",
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall!
                            .copyWith(color: white)))),
            Gap(w: 1.w),
            Text(startLocation,
                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    fontSize: 12,
                    color: primaryColor,
                    fontWeight: FontWeight.w600))
          ],
        ),
      ),
      Padding(
        padding:
            EdgeInsets.symmetric(horizontal: hPadding ?? 14.w, vertical: 10),
        child: const Align(
            alignment: Alignment.centerLeft,
            child: VerticalDottedLine(height: 20)),
      ),
      SizedBox(
        width: MediaQuery.sizeOf(context).width * 0.8,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
                width: 30,
                height: 30,
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                    color: primaryColor,
                    border: Border.all(
                      color: primaryColor,
                    ),
                    borderRadius: BorderRadius.circular(57)),
                child: Center(
                    child: Text("B",
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(
                            color: white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600)))),
            Gap(w: 1.w),
            Text(destinationLocation,
                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    fontSize: 12,
                    color: primaryColor,
                    fontWeight: FontWeight.w600))
          ],
        ),
      ),
    ],
  );
}
