import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:yalla_gai_driver/core/shared_widgets/gap.dart';
import 'package:yalla_gai_driver/core/utils/colors.dart';
import 'package:yalla_gai_driver/core/utils/images.dart';

class RequestCard extends StatefulWidget {
  final String requestID;
  final String user;
  final String userPhoto;
  final DateTime date;
  final num fare;
  final num yallaPercentage;
  final num total;
  final double startLng;
  final double startLat;
  final double destLng;
  final double destLat;
  final String paymentMode;

  RequestCard(
      {required this.requestID,
      required this.date,
      required this.user,
      required this.userPhoto,
      required this.fare,
      required this.total,
      required this.yallaPercentage,
      required this.destLat,
      required this.destLng,
      required this.startLat,
      required this.startLng,
      required this.paymentMode});

  @override
  State<RequestCard> createState() => _RequestCardState();
}

class _RequestCardState extends State<RequestCard> {
  bool showMore = false;
  final Completer<GoogleMapController> _controller = Completer();
  List<LatLng> routePoints = [];

  BitmapDescriptor sourceIcon = BitmapDescriptor.defaultMarker;
  BitmapDescriptor destinationIcon = BitmapDescriptor.defaultMarker;
  @override
  initState() {
    setSourceAndDestinationIcons();

    super.initState();
  }

  void setSourceAndDestinationIcons() async {
    sourceIcon = await BitmapDescriptor.fromAssetImage(
        const ImageConfiguration(
            devicePixelRatio: 5, size: Size.fromRadius(50)),
        locationAMarker);
    destinationIcon = await BitmapDescriptor.fromAssetImage(
        const ImageConfiguration(
            devicePixelRatio: 5, size: Size.fromRadius(50)),
        locationBMarker);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        width: 90.w,
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
            color: primaryColorLight,
            borderRadius: BorderRadius.all(Radius.circular(10))),
        child: Column(
          children: [
            Row(
              children: [
                Text('#${widget.requestID}',
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        )),
                Gap(
                  w: 5,
                ),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                        border: Border(
                            left: BorderSide(color: Colors.grey[400]!),
                            right: BorderSide(color: Colors.grey[400]!))),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Gap(
                          w: 5,
                        ),
                        CircleAvatar(
                            radius: 3.h,
                            backgroundImage: NetworkImage(widget.userPhoto)),
                        Gap(
                          w: 5,
                        ),
                        SizedBox(
                          width: 90,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.user,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium!
                                    .copyWith(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                overflow: TextOverflow.clip,
                              ),
                              Gap(
                                h: 5,
                              ),
                              Text(
                                DateFormat('dd MMM yyyy HH:mm:ss')
                                    .format(widget.date),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium!
                                    .copyWith(
                                      fontSize: 8,
                                      fontWeight: FontWeight.w600,
                                    ),
                                overflow: TextOverflow.clip,
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                Gap(
                  w: 5,
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('JOD',
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            )),
                    Divider(
                      height: 1,
                    ),
                    Text('${widget.fare}',
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: primaryColor)),
                  ],
                ),
                Gap(
                  w: 10,
                ),
                InkWell(
                    onTap: () {
                      setState(() {
                        showMore = !showMore;
                      });
                    },
                    child: Icon(Icons.keyboard_arrow_down_outlined))
              ],
            ),
            showMore
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Divider(),
                      Gap(),
                      Center(
                        child: Container(
                          height: 20.h,
                          clipBehavior: Clip.antiAlias,
                          decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10))),
                          child: GoogleMap(
                            initialCameraPosition: CameraPosition(
                              target: LatLng(widget.startLat, widget.startLng),
                              zoom: 14.5,
                            ),
                            onMapCreated: (controller) {
                              _controller.complete(controller);
                            },
                            markers: {
                              Marker(
                                  markerId: const MarkerId("driver_source"),
                                  icon: sourceIcon,
                                  position:
                                      LatLng(widget.startLat, widget.startLng)),
                              Marker(
                                  markerId:
                                      const MarkerId("driver_destination"),
                                  icon: destinationIcon,
                                  position:
                                      LatLng(widget.destLat, widget.destLng)),
                            },
                          ),
                        ),
                      ),
                      Gap(),
                      Text('Payment Details',
                          style:
                              Theme.of(context).textTheme.bodyMedium!.copyWith(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  )),
                      Divider(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Fare',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600,
                                      )),
                              Text('${widget.fare} JOD',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                      )),
                            ],
                          ),
                          VerticalDivider(),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('YallaGai’s Percentage',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600,
                                      )),
                              Text('${widget.yallaPercentage} JOD',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                      )),
                            ],
                          ),
                          VerticalDivider(),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Total',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600,
                                      )),
                              Text('${widget.total} JOD',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                      )),
                            ],
                          ),
                        ],
                      ),
                      Gap(),
                      Center(
                        child: Container(
                          padding: EdgeInsets.only(
                              top: 8, bottom: 8, left: 16, right: 16),
                          decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(20)),
                              color: primaryColorDark),
                          child: Text('Payment Mode  : ${widget.paymentMode}',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium!
                                  .copyWith(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: white)),
                        ),
                      )
                    ],
                  )
                : Container()
          ],
        ));
  }
}
