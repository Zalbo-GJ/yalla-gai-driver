import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:yalla_gai_driver/core/routes/paths.dart' as path;

import '../../../../core/shared_widgets/dialog_holder.dart';
import '../../../../core/shared_widgets/gap.dart';
import '../../../../core/utils/colors.dart';

import '../../../../core/utils/images.dart';
import '../../domain/entity/location_entity.dart';
import '../../domain/entity/ride_request.dart';
import '../widgets/add_cur_position.dart';
import '../widgets/add_police_location_bottom_sheet.dart';
import '../widgets/available_section.dart';
import '../widgets/circle_button_with_icon.dart';
import '../widgets/counter_widget.dart';
import '../widgets/custom_drawer.dart';
import '../widgets/gender_selection_widget.dart';
import '../widgets/home_drawer_holder.dart';
import '../widgets/police_station_bottom_sheet.dart';
import '../widgets/radius_selector.dart';
import '../widgets/scheduled_orders.dart';
import '../widgets/traffic_popup.dart';
import '../widgets/unavailable_view.dart';
import '../widgets/warning_enable_location.dart';

class DriverHome extends StatefulWidget {
  const DriverHome({super.key});

  @override
  State<DriverHome> createState() => _DriverHomeState();
}

class _DriverHomeState extends State<DriverHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: white,
        drawerScrimColor: Colors.transparent,
        drawer: CustomDrawer(),
        body: ScaffoldBody());
  }
}

class ScaffoldBody extends StatefulWidget {
  ScaffoldBody({super.key});

  @override
  State<ScaffoldBody> createState() => _ScaffoldBodyState();
}

class _ScaffoldBodyState extends State<ScaffoldBody> {
  bool trafficEnabled = false;
  int radius = 3;
  bool available = false;
  bool genderWidget = false;
  bool radiusWidget = false;
  bool showCrowed = false;
  bool showPoliceStations = false;
  String gender = "Male";

  final Completer<GoogleMapController> _controller = Completer();
  Set<Marker> _markers = {};
  Set<Circle> circles = {};
  var currentLocation = LatLng(8.90042, 38.72334);

  BitmapDescriptor? policeStation;

  @override
  void initState() {
    super.initState();
    requestLocationPermissions();
    initializeMarkerImages();
    Timer(const Duration(seconds: 10), () async {
      setState(() {
        onNewRequest();
      });
    });
  }

  void drawCircles() {
    List<LatLng> centerCircle = [
      LatLng(currentLocation.latitude, currentLocation.longitude),
      LatLng(
          currentLocation.latitude - 0.0113, currentLocation.longitude + 0.003),
      LatLng(
          currentLocation.latitude + 0.020, currentLocation.longitude - 0.022),
      LatLng(
          currentLocation.latitude + 0.022, currentLocation.longitude - 0.012),
    ];
    circles = Set.from(centerCircle
        .asMap()
        .map((index, LatLng latLng) {
          return MapEntry(index, LatLng(latLng.latitude, latLng.longitude));
        })
        .entries
        .toList()
        .map((center) => Circle(
              circleId: CircleId(center.value.toString()),
              radius: center.key == 0 ? 200 : 800,
              center: center.value,
              fillColor: center.key == 0
                  ? primaryColor.withOpacity(0.1)
                  : primaryColor.withOpacity(0.35), // purple.withOpacity(0.35)
              strokeColor: Colors.transparent, // purple.withOpacity(0.5)
              onTap: () {},
            )));
    setState(() {});
  }

  void initializeMarkerImages() async {
    policeStation = await BitmapDescriptor.fromAssetImage(
      ImageConfiguration.empty,
      trafficStationMarker,
    );

    setState(() {});
  }

  void setPoliceStations() {
    List<LatLng> centerCircle = [
      LatLng(currentLocation.latitude, currentLocation.longitude),
      LatLng(currentLocation.latitude - 0.0013,
          currentLocation.longitude + 0.0022),
      LatLng(
          currentLocation.latitude + 0.010, currentLocation.longitude - 0.0112),
      LatLng(currentLocation.latitude + 0.0102,
          currentLocation.longitude - 0.0012),
    ];

    _markers = Set.from(centerCircle.map((pos) {
      return Marker(
          markerId: MarkerId(pos.toString()),
          icon: policeStation ?? BitmapDescriptor.defaultMarker,
          position: pos,
          onTap: () async {
            showModalBottomSheet(
                context: context,
                builder: (BuildContext context) {
                  return PoliceStationBottomSheet(location: pos);
                });
          });
    }));
  }

  void setCurrentLocation() async {
    Position position = await Geolocator.getCurrentPosition();

    setState(() {
      currentLocation = LatLng(position.latitude, position.longitude);
    });

    if (_controller.isCompleted) {
      final GoogleMapController controller = await _controller.future;
      controller.animateCamera(CameraUpdate.newLatLng(
        LatLng(currentLocation.latitude, currentLocation.longitude),
      ));
      drawCircles();
      setPoliceStations();
    }
  }

  void requestLocationPermissions() async {
    PermissionStatus status = await Permission.location.request();
    if (status.isGranted) {
    } else {
      showDialog(
        context: context,
        barrierColor: Colors.transparent,
        builder: (BuildContext context) {
          return Container(
            color: Colors.transparent,
            child: Stack(
              children: [
                BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
                  child: Container(
                    color: white.withOpacity(0.2),
                    child: LocationWarning(
                      onCancelPressed: () {
                        Navigator.of(context).pop();
                      },
                      onEnablePressed: () async {
                        await openAppSettings();
                      },
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GoogleMap(
          myLocationEnabled: true,
          trafficEnabled: trafficEnabled,
          initialCameraPosition: const CameraPosition(
            target: LatLng(31.9497, 35.9320),
            zoom: 14.5,
          ),
          onMapCreated: (controller) {
            _controller.complete(controller);
            setCurrentLocation();
          },
          circles: showCrowed ? circles : {},
          markers: showPoliceStations ? _markers : {},
        ),
        const HomeDrawerHolder(),
        Container(
            margin: const EdgeInsets.only(top: 105),
            child: ToggleButton(
              value: available,
              onToggleChanged: (isToggled) async {
                var nextResult = false;

                if (isToggled) {
                  nextResult = await context.push(path.services) as bool;
                }
                setState(
                  () {
                    available = nextResult;
                  },
                );
              },
            )),
        leftSideActions(),
        rightSideActions(),
        if (genderWidget)
          Positioned(
            bottom: 200,
            left: 100,
            child: GenderSelectionWidget(
                selectedGender: gender,
                onGenderSelected: (currentGender) {
                  setState(() {
                    gender = currentGender;
                  });
                }),
          ),
        if (radiusWidget)
          Positioned(
            bottom: 200,
            right: 100,
            child: RadiusSelectionWidget(
                selectedRadius: radius,
                onRadiusSelected: (currentRadius) {
                  setState(() {
                    radius = currentRadius;
                  });
                },
                onSet: () {
                  setState(() {
                    radiusWidget = false;
                  });
                }),
          ),
        if (!available) Positioned(bottom: 0, child: UnavailableView())
      ],
    );
  }

  leftSideActions() {
    return Positioned(
      bottom: 150,
      left: 20,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CircleButton(
            shadow: true,
            imageIcon: Transform.scale(
              scale: 0.5,
              child: SvgPicture.asset(threePeopleIcon,
                  color: showCrowed ? white : black),
            ),
            onTap: onShowCrowedPressed,
            backgroundColor: showCrowed ? primaryColor : white,
          ),
          const Gap(),
          CircleButton(
            shadow: true,
            imageIcon: Transform.scale(
                scale: 0.5,
                child: Icon(Icons.male_rounded,
                    size: 60, color: genderWidget ? white : black)),
            backgroundColor: genderWidget ? primaryColor : white,
            onTap: onGenderButtonPressed,
          ),
          const Gap(),
          CircleButton(
            shadow: true,
            onTap: onCounterPressed,
            imageIcon: Transform.scale(
              scale: 0.5,
              child:
                  Transform.scale(scale: 1.1, child: Image.asset(counterIcon)),
            ),
            backgroundColor: white,
          ),
          const Gap(),
          CircleButton(
            shadow: true,
            backgroundColor: showPoliceStations ? primaryColor : white,
            onTap: onPoliceStationPressed,
            imageIcon: Transform.scale(
              scale: 0.5,
              child: SvgPicture.asset(trafficIcon,
                  color: showPoliceStations ? white : black),
            ),
          ),
        ],
      ),
    );
  }

  rightSideActions() {
    return Positioned(
      bottom: 150,
      right: 20,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CircleButton(
              shadow: true,
              imageIcon: Transform.scale(
                  scale: 0.5,
                  child: Icon(Icons.radar_outlined,
                      size: 60, color: radiusWidget ? white : black)),
              backgroundColor: radiusWidget ? primaryColor : white,
              onTap: onRadiusButtonPressed),
          const Gap(),
          CircleButton(
            shadow: true,
            imageIcon: Transform.scale(
              scale: 0.5,
              child: const Icon(Icons.schedule, size: 60),
            ),
            onTap: onScheduledRides,
            backgroundColor: white,
          ),
          const Gap(),
          CircleButton(
            shadow: true,
            imageIcon: Transform.scale(
              scale: 0.5,
              child: Icon(Icons.traffic,
                  size: 60, color: trafficEnabled ? white : black),
            ),
            onTap: onTrafficPressed,
            backgroundColor: trafficEnabled ? primaryColor : white,
          ),
          const Gap(),
          CircleButton(
            shadow: true,
            imageIcon: Transform.scale(
              scale: 0.5,
              child: Padding(
                padding: const EdgeInsets.only(right: 5, top: 5),
                child: SvgPicture.asset(
                  currentLocationPointer,
                ),
              ),
            ),
            onTap: () {
              setCurrentLocation();
            },
            backgroundColor: white,
          ),
        ],
      ),
    );
  }

  onNewRequest() {
    LocationEntity pickUpLocation = LocationEntity(
      locationText: "Basman Amman, Jordan",
      latitude: 31.9503,
      longitude: 35.90150,
      streetName: null,
    );

    LocationEntity dropLocation = LocationEntity(
      locationText: "Jabal Al HusseinAmman, Jordan",
      latitude: 31.95022,
      longitude: 36.90450,
      streetName: null,
    );

    RideRequest rideRequest = RideRequest(
      name: "John Doe",
      profilePicture: "https://example.com/profile_picture.jpg",
      userPickUpLocation: pickUpLocation,
      userDropLocation: dropLocation,
    );
    context.push(path.newRideRequest, extra: {"rideRequest": rideRequest});
  }

  onCounterPressed() {
    showCustomDialog(context, CounterWidget());
  }

  onShowCrowedPressed() {
    setState(() {
      showCrowed = !showCrowed;
    });
  }

  onScheduledRides() {
    showModalBottomSheet(
        isScrollControlled: true,
        context: context,
        builder: (BuildContext context) {
          return ScheduledOrders();
        });
  }

  onGenderButtonPressed() {
    setState(() {
      radiusWidget = false;
      genderWidget = !genderWidget;
    });
  }

  onRadiusButtonPressed() {
    setState(() {
      genderWidget = false;
      radiusWidget = !radiusWidget;
    });
  }

  onTrafficPressed() {
    setState(() {
      trafficEnabled = !trafficEnabled;
    });
    if (trafficEnabled) showCustomDialog(context, const TrafficPopup());
  }

  onPoliceStationPressed() async {
    if (showPoliceStations) {
      setState(() => showPoliceStations = false);
      return;
    }
    final bool? action = await showModalBottomSheet<bool?>(
        context: context,
        builder: (BuildContext context) {
          return AddPoliceLocationBottomSheet();
        });
    if (!(action ?? false)) {
      showModalBottomSheet(
          context: context,
          builder: (BuildContext context) {
            return AddCurPositionBottomSheet(location: currentLocation);
          });
    } else {
      setState(() {
        if (action ?? false) showPoliceStations = !showPoliceStations;
      });
    }
  }
}
