import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import 'package:yalla_gai_driver/features/booking/presentation/widgets/request_bottom_sheet.dart';

import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/shared_widgets/gap.dart';
import '../../../../core/utils/colors.dart';
import '../../../../core/utils/get_polyline_points.dart';
import '../../../../core/utils/images.dart';
import '../../domain/entity/location_entity.dart';
import '../../domain/entity/ride_request.dart';
import '../widgets/custom_drawer.dart';
import '../widgets/home_drawer_holder.dart';

class NewRideRequest extends StatelessWidget {
  RideRequest request;

  NewRideRequest({super.key, required this.request});

  RideRequest rideRequest = RideRequest(
    name: "John Doe",
    profilePicture: "https://example.com/profile_picture.jpg",
    userPickUpLocation: LocationEntity(
      locationText: "Basman Amman, Jordan",
      latitude: 31.9503,
      longitude: 35.90150,
      streetName: null,
    ),
    userDropLocation: LocationEntity(
      locationText: "Jabal Al HusseinAmman, Jordan",
      latitude: 31.95022,
      longitude: 35.90850,
      streetName: null,
    ),
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: white,
        drawerScrimColor: Colors.transparent,
        drawer: CustomDrawer(),
        bottomSheet: RequestBottomSheet(),
        body: ScaffoldBody(request: rideRequest));
  }
}

class RingtonePlayer {}

class ScaffoldBody extends StatefulWidget {
  RideRequest request;

  ScaffoldBody({super.key, required this.request});

  @override
  State<ScaffoldBody> createState() => _ScaffoldBodyState();
}

class _ScaffoldBodyState extends State<ScaffoldBody> {
  final Completer<GoogleMapController> _controller = Completer();
  List<LatLng> routePoints = [];
  PolylinePoints polylinePoints = PolylinePoints();
  BitmapDescriptor sourceIcon = BitmapDescriptor.defaultMarker;
  BitmapDescriptor destinationIcon = BitmapDescriptor.defaultMarker;
  late AudioPlayer audioPlayer;

  @override
  initState() {
    playRingtone();
    setSourceAndDestinationIcons();
    getPolylineBetweenTwoPoints(
        LatLng(widget.request.userPickUpLocation.latitude,
            widget.request.userPickUpLocation.longitude),
        LatLng(widget.request.userDropLocation.latitude,
            widget.request.userDropLocation.longitude),
        setState,
        routePoints,
        polylinePoints);
    super.initState();
  }

  @override
  dispose() {
    stopRingtone();
    super.dispose();

  }

  void playRingtone() async {
    audioPlayer = AudioPlayer();
    audioPlayer.play(
        AssetSource(
          'sounds/new_request_ringtone.mp3',
        ),
        position: const Duration(seconds: 20),
        mode: PlayerMode.mediaPlayer
        )
        ;
  }

  void stopRingtone() {
    audioPlayer.stop();
  }

  void setSourceAndDestinationIcons() async {
    sourceIcon = await BitmapDescriptor.fromAssetImage(
        const ImageConfiguration(devicePixelRatio: 2.5), driverMapMarker);
    destinationIcon = await BitmapDescriptor.fromAssetImage(
        const ImageConfiguration(devicePixelRatio: 2.5), userMapMarker);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      GoogleMap(
        initialCameraPosition: CameraPosition(
          target: LatLng(widget.request.userPickUpLocation.latitude,
              widget.request.userPickUpLocation.longitude),
          zoom: 14.5,
        ),
        onMapCreated: (controller) {
          _controller.complete(controller);
        },
        markers: {
          Marker(
              markerId: const MarkerId("driver_source"),
              icon: sourceIcon,
              position: LatLng(widget.request.userPickUpLocation.latitude,
                  widget.request.userPickUpLocation.longitude)),
          Marker(
              markerId: const MarkerId("driver_destination"),
              icon: destinationIcon,
              position: LatLng(widget.request.userDropLocation.latitude,
                  widget.request.userDropLocation.longitude)),
        },
        polylines: {
          Polyline(
              polylineId: PolylineId('route'),
              color: Colors.black,
              width: 5,
              points: routePoints),
        },
      ),
      const HomeDrawerHolder(),
      Positioned(
        top: 100,
        child: Container(
            width: MediaQuery.sizeOf(context).width,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(22),
                bottomRight: Radius.circular(22),
              ),
            ),
            child: Column(children: [
              Row(children: [
                SizedBox(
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
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall!
                                      .copyWith(
                                          color: white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600)))),
                      Gap(w: 2.w),
                      Text("WWR6+WRC, Haykai Az Zibin, Amman, Jordan",
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall!
                              .copyWith(
                                  fontSize: 12,
                                  color: primaryColor,
                                  fontWeight: FontWeight.w600))
                    ]))
              ]),
              Gap(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  CustomButton(
                      width: 34.w,
                      height: 5.h,
                      buttonText: "300m",
                      borderRadius: 14,
                      borderOnly: true,
                      onPressed: () {}),
                  Container(
                      height: 40, color: black.withOpacity(0.1), width: 1),
                  CustomButton(
                      width: 34.w,
                      height: 5.h,
                      buttonText: "20 JOD",
                      borderRadius: 14,
                      onPressed: () {})
                ],
              )
            ])),
      )
    ]);
  }
}
