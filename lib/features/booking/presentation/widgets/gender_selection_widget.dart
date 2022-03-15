import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:yalla_gai_driver/core/utils/colors.dart';
import 'package:yalla_gai_driver/core/utils/images.dart';

import '../../../../core/shared_widgets/gap.dart';

class GenderSelectionWidget extends StatefulWidget {
  final String selectedGender;
  final Function(String) onGenderSelected;

  GenderSelectionWidget(
      {required this.selectedGender, required this.onGenderSelected});

  @override
  _GenderSelectionWidgetState createState() => _GenderSelectionWidgetState();
}

class _GenderSelectionWidgetState extends State<GenderSelectionWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: 200,
      padding:  const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            'Choose Gender',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Gap(),
          Divider(),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  widget.onGenderSelected('Male');
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Icon(
                    //   Icons.male,
                    //   size: 40,
                    //   color: widget.selectedGender == 'Male'
                    //       ? primaryColor
                    //       : Colors.grey,
                    // ),
                    SvgPicture.asset(
                        widget.selectedGender == "Male"
                            ? maleIconSelected
                            : maleIconUnSelected,
                        width: 40,
                        height: 40),
                    Gap(w: 3.w),
                    Text(
                      'Male',
                      style: TextStyle(
                        color: widget.selectedGender == 'Male'
                            ? primaryColor
                            : Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              Divider(),
              GestureDetector(
                onTap: () {
                  widget.onGenderSelected('Female');
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SvgPicture.asset(widget.selectedGender == "Female" ? femaleIconSelected : femaleIconUnSelected, width: 40, height:40),
                    Gap(w: 3.w),
                    Text(
                      'Female',
                      style: TextStyle(
                        color: widget.selectedGender == 'Female'
                            ? primaryColor
                            : Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
