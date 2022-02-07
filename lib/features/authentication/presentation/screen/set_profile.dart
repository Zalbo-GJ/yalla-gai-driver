import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/utils/images.dart';

import '../../../../core/routes/paths.dart' as path;
import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/shared_widgets/custom_textfield.dart';
import '../../../../core/shared_widgets/gap.dart';
import '../../../../core/utils/colors.dart';
import '../widgets/car_type_form.dart';
import '../widgets/circular_check_box.dart';
import '../widgets/image_radio.dart';
import '../widgets/text_underline.dart';

class SetProfile extends StatefulWidget {
  const SetProfile({Key? key}) : super(key: key);

  @override
  State<SetProfile> createState() => _SetProfileState();
}

class _SetProfileState extends State<SetProfile> {
  final TextEditingController _fullNameEditingController =
      TextEditingController();
  final TextEditingController _passwordEditingController =
      TextEditingController();
  final _formKey = GlobalKey<FormState>();
  File? profileImage;
  File? carPhotoOne;
  File? carPhotoTwo;
  File? driverLicenseOne;
  File? driverLicenseTwo;
  File? vehicleLicenseOne;
  File? vehicleLicenseTwo;
  File? certificateOfNonSecurityOne;
  File? certificateOfNonSecurityTwo;
  bool firstTerm = false;
  bool secondTerm = false;

  final picker = ImagePicker();
  int selectedRadio = 1;

  Future<File?> _getImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      return File(pickedFile.path);
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: white,
        centerTitle: true,
        title: Text("Fill Your Profile",
            style: Theme.of(context).textTheme.displayMedium),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.h),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(children: [
                        Container(
                          width:
                              140, // adjust the width as per your requirement
                          height:
                              140, // adjust the height as per your requirement
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: black.withOpacity(0.2),
                              width: 2,
                            ),
                          ),
                          child: CircleAvatar(
                            maxRadius: 80,
                            backgroundColor: Colors.white,
                            child: profileImage == null
                                ? SvgPicture.asset(
                                    personIcon,
                                    height: 70,
                                    width: 80,
                                  )
                                : CircleAvatar(
                                    backgroundColor: white,
                                    maxRadius: 80,
                                    backgroundImage: FileImage(
                                      profileImage!,
                                    )),
                          ),
                        ),
                        Positioned(
                          bottom: 12,
                          right: 15,
                          child: InkWell(
                            onTap: () async {
                              profileImage = await _getImage();
                              setState(() {});
                            },
                            child: Container(
                                width: 25,
                                height: 35,
                                child: const Center(
                                  child: Icon(Icons.photo_camera, size: 40),
                                )),
                          ),
                        ),
                      ]),
                    ],
                  ),
                ),
              ),
            ),
            Gap(
              h: 3.h,
            ),
            CustomTextField(
              width: 65.5.w,
              hintText: "Arabic Name",
              validator: (v) => null,
              textEditingController: _fullNameEditingController,
              borderRadius: 4,
            ),
            const Gap(h: 5),
            CustomTextField(
              width: 65.5.w,
              hintText: "English Name",
              validator: (v) => null,
              textEditingController: _fullNameEditingController,
              borderRadius: 4,
            ),
            Gap(
              h: 4.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ImageRadio(
                  imagePath: selectedRadio == 1
                      ? maleIconSelected
                      : maleIconUnSelected,
                  value: 1,
                  groupValue: selectedRadio,
                  label: "Male",
                  onChanged: (value) {
                    setState(() {
                      selectedRadio = value ?? 0;
                    });
                  },
                ),
                ImageRadio(
                  imagePath: selectedRadio == 2
                      ? femaleIconSelected
                      : femaleIconUnSelected,
                  value: 2,
                  groupValue: selectedRadio,
                  label: "Female",
                  onChanged: (value) {
                    setState(() {
                      selectedRadio = value ?? 1;
                    });
                  },
                ),
              ],
            ),
            Gap(h: 3.h),
            Padding(
              padding: EdgeInsets.only(left: 17.w),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text("Date Of Birth",
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          color: grey,
                        )),
              ),
            ),
            Gap(h: 2.h),
            SizedBox(
              width: 66.5.w,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 65,
                    height: 60,
                    child: TextField(
                      style: Theme.of(context).textTheme.bodySmall,
                      cursorColor: primaryColor,
                      controller: _fullNameEditingController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                          labelText: 'MM',
                          labelStyle: Theme.of(context).textTheme.bodySmall,
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12)),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: primaryColor),
                          )),
                    ),
                  ),
                  const Gap(w: 10),
                  SizedBox(
                    width: 65,
                    height: 60,
                    child: TextField(
                      style: Theme.of(context).textTheme.bodySmall,
                      cursorColor: primaryColor,
                      controller: _fullNameEditingController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                          labelText: 'DD',
                          labelStyle: Theme.of(context).textTheme.bodySmall,
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12)),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: primaryColor),
                          )),
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 85,
                    height: 60,
                    child: TextField(
                      style: Theme.of(context).textTheme.bodySmall,
                      keyboardType: TextInputType.number,
                      cursorColor: primaryColor,
                      decoration: InputDecoration(
                          labelText: 'YY',
                          labelStyle: Theme.of(context).textTheme.bodySmall,
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12)),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: primaryColor),
                          )),
                    ),
                  ),
                ],
              ),
            ),
            CustomTextField(
              width: 65.5.w,
              hintText: "Id Number",
              validator: (v) => null,
              textEditingController: _passwordEditingController,
              borderRadius: 4,
            ),
            const Gap(),
            SizedBox(
              width: 65.5.w,
              child: CarTypeForm(
                controller: TextEditingController(),
              ),
            ),
            CustomTextField(
              width: 65.5.w,
              hintText: "Car Model",
              validator: (v) => null,
              textEditingController: _passwordEditingController,
              borderRadius: 4,
            ),
            const Gap(),
            CustomTextField(
              width: 65.5.w,
              hintText: "Car Industry",
              validator: (v) => null,
              textEditingController: _passwordEditingController,
              borderRadius: 4,
            ),
            const Gap(),
            CustomTextField(
              width: 66.5.w,
              hintText: "Plate Number",
              validator: (v) => null,
              textEditingController: _passwordEditingController,
              borderRadius: 4,
            ),
            const Gap(),
            CustomTextField(
              width: 65.5.w,
              hintText: "Category Of Car",
              validator: (v) => null,
              textEditingController: _passwordEditingController,
              borderRadius: 4,
            ),
            Gap(h: 4.h),
            const TextUnderLine(text: "Car Photo"),
            const Gap(),
            photoFields(carPhotoOne, carPhotoTwo, () async {
              carPhotoOne = await _getImage();
              setState(() {});
            }, () async {
              carPhotoTwo = await _getImage();
              setState(() {});
            }),
            const Gap(),
            const TextUnderLine(text: "Driver License"),
            const Gap(),
            photoFields(driverLicenseOne, driverLicenseTwo, () async {
              driverLicenseOne = await _getImage();
              setState(() {});
            }, () async {
              driverLicenseTwo = await _getImage();
              setState(() {});
            }),
            const Gap(),
            const TextUnderLine(text: "Vehicle License"),
            const Gap(),
            photoFields(vehicleLicenseOne, vehicleLicenseTwo, () async {
              vehicleLicenseOne = await _getImage();
              setState(() {});
            }, () async {
              vehicleLicenseTwo = await _getImage();
              setState(() {});
            }),
            const Gap(),
            const TextUnderLine(text: "Certificate of Non Security"),
            const Gap(),
            photoFields(
                certificateOfNonSecurityOne, certificateOfNonSecurityTwo,
                () async {
              certificateOfNonSecurityOne = await _getImage();
              setState(() {});
            }, () async {
              certificateOfNonSecurityTwo = await _getImage();
              setState(() {});
            }),
             Gap(h: 3.h),
            CircularCheckbox(
                text:
                    "I agree to terms and conditions, services, policies and prices",
                value: firstTerm,
                onChanged: (value) {
                  setState(() {
                    firstTerm = value;
                  });
                }),
                const Gap(),
                CircularCheckbox(
                text:
                    "I agree to terms and conditions including working with us",
                value: secondTerm,
                onChanged: (value) {
                  setState(() {
                    secondTerm = value;
                  });
                }),
            Gap(h: 4.h),
            CustomButton(
              height: 55,
              buttonText: "Create Account",
              borderRadius: 12,
              onPressed: firstTerm && secondTerm ? () {
                // context.push(path.home);
              }: null,
            ),
            Gap(h: 4.h),
          ]),
        ),
      ),
    );
  }

  Widget photoFields(File? imageFieldOne, File? imageFieldTwo,
      void Function() onPressedOne, onPressedTwo) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Container(
          width: 150,
          height: 150,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.withOpacity(0.5), width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: imageFieldOne == null
              ? Center(
                  child: IconButton(
                    onPressed: onPressedOne,
                    icon: Icon(Icons.upload_file_outlined,
                        size: 50,
                        weight: 1,
                        color: Colors.grey.withOpacity(0.5)),
                  ),
                )
              : Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                          fit: BoxFit.cover,
                          image: FileImage(
                            imageFieldOne,
                          )))),
        ),
        Container(
          width: 150,
          height: 150,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.withOpacity(0.5), width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: imageFieldTwo == null
              ? Center(
                  child: IconButton(
                    onPressed: onPressedTwo,
                    icon: Icon(Icons.upload_file_outlined,
                        size: 50,
                        weight: 1,
                        color: Colors.grey.withOpacity(0.5)),
                  ),
                )
              : Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                          fit: BoxFit.cover,
                          image: FileImage(
                            imageFieldTwo,
                          )))),
        ),
      ],
    );
  }
}
