import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:yalla_gai_driver/core/shared_widgets/dialog_holder.dart';
import 'package:yalla_gai_driver/features/booking/presentation/widgets/get_directions.dart';
import '../../../../core/utils/colors.dart';
import '../../../../core/utils/get_polyline_points.dart';
import '../../../../core/utils/images.dart';
import '../../../../core/utils/launch_google_maps.dart';
import '../../domain/entity/location_entity.dart';
import '../../domain/entity/ride_request.dart';
import '../widgets/countdown_with_fare.dart';
import '../widgets/custom_drawer.dart';
import '../widgets/finished_trip_modal.dart';
import '../widgets/home_drawer_holder.dart';
import '../widgets/swipe_button.dart';

class TripStarted extends StatelessWidget {
  // RideRequest request;

  // TripStarted({super.key, required this.request});

  TripStarted({
    super.key,
  });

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
        body: ScaffoldBody(request: rideRequest));
  }
}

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

  late DateTime startTime;
  late DateTime endTime;
  late Duration elapsedTime;
  late Timer timer;
  late Timer pricer;

  late ValueNotifier<Duration> elapsedTimeNotifier;
  late ValueNotifier<double> priceChangeNotifier;

  @override
  initState() {
    setSourceAndDestinationIcons();
    getPolylineBetweenTwoPoints(
        LatLng(widget.request.userPickUpLocation.latitude,
            widget.request.userPickUpLocation.longitude),
        LatLng(widget.request.userDropLocation.latitude,
            widget.request.userDropLocation.longitude),
        setState,
        routePoints,
        polylinePoints);

    startTime = DateTime.now();
    elapsedTime = Duration.zero;
    elapsedTimeNotifier = ValueNotifier<Duration>(elapsedTime);
    timer = Timer.periodic(const Duration(seconds: 1), _updateElapsedTime);
    pricer =
        Timer.periodic(const Duration(seconds: 1), _updatePriceChangeNotifier);
    priceChangeNotifier = ValueNotifier<double>(0);

    super.initState();
  }

  void _updateElapsedTime(Timer t) {
    final newElapsedTime = DateTime.now().difference(startTime);
    elapsedTimeNotifier.value = newElapsedTime;
  }

  void _updatePriceChangeNotifier(Timer t) {
    final newElapsedTime = DateTime.now().difference(startTime);

    final newPrice = newElapsedTime.inSeconds * 0.001;

    priceChangeNotifier.value = newPrice;
  }

  void setSourceAndDestinationIcons() async {
    sourceIcon = await BitmapDescriptor.fromAssetImage(
        const ImageConfiguration(devicePixelRatio: 2.5), driverMapMarker);
    destinationIcon = await BitmapDescriptor.fromAssetImage(
        const ImageConfiguration(devicePixelRatio: 2.5), locationBMarker);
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
              polylineId: const PolylineId('route'),
              color: Colors.black,
              width: 5,
              points: routePoints),
        },
      ),
      const HomeDrawerHolder(),
      Positioned(
        top: 115,
        child: CountDownWithFare(
            elapsedTimeNotifier: elapsedTimeNotifier,
            priceChangeNotifier: priceChangeNotifier,
            timer: timer,
            pricer: pricer),
      ),
      Positioned(
          bottom: 0,
          child: Container(
              height: 130,
              width: MediaQuery.sizeOf(context).width,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22), color: white),
              child: Center(
                child: SizedBox(
                  width: 85.5.w,
                  child: CustomSwipeButton(
                      onSwipe: () {
                        setState(() {
                          stopTimer();
                        });
                        showBottomSheet(
                            context: context,
                            enableDrag: false,
                            builder: (context) {
                              return TripFinisedModal();
                            });
                      },
                      text: "End Trip"),
                ),
              ))),
      Positioned(
        bottom: 110,
        right: 20,
        child: GetDirectionsButton(onPressed: () {
          launchGoogleMapsApp(widget.request.userDropLocation.latitude,
              widget.request.userDropLocation.longitude);
        }),
      ),
    ]);
  }

  stopTimer() {
    timer.cancel();
    pricer.cancel();
  }
}
