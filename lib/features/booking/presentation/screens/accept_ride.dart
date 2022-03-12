import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:yalla_gai_driver/features/booking/presentation/widgets/request_bottom_sheet.dart';
import '../../../../core/utils/colors.dart';
import '../../../../core/utils/get_polyline_points.dart';
import '../../../../core/utils/images.dart';
import '../../domain/entity/location_entity.dart';
import '../../domain/entity/ride_request.dart';
import '../widgets/custom_drawer.dart';
import '../widgets/home_drawer_holder.dart';
import '../widgets/accept_trip_bottom_sheet.dart';

class AcceptRide extends StatelessWidget {
  // RideRequest request;

  // AcceptRide({super.key, required this.request});
  AcceptRide({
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
        bottomSheet: AcceptTripBottomSheet(rideRequest: rideRequest,),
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
    super.initState();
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
              polylineId: const PolylineId('route'),
              color: Colors.black,
              width: 5,
              points: routePoints),
        },
      ),
      const HomeDrawerHolder(),
    ]);
  }
}
