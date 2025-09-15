import 'dart:async';

import 'package:makcha/base/base_viewmodel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';

import '../../../../models/car_model.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

import '../../../../resources/app_color.dart';
import 'order_wash_page.dart';

class OrderWashVM extends BaseViewModel {
  stt.SpeechToText speech = stt.SpeechToText();
  Map<MarkerId, Marker> markers = <MarkerId, Marker>{};
  final controllerPickDate = TextEditingController();
  final controllerAddress = TextEditingController();
  final controllerTime = TextEditingController();
  final controllerNote = TextEditingController();
  final oCcy = NumberFormat("#,###,###", "ko-KR");
  final simpleCurrency = NumberFormat.simpleCurrency(locale: 'ko-KR', decimalDigits: 2);
  Completer<GoogleMapController> mapController = Completer<GoogleMapController>();
  String listenName = "";
  String model = "";
  String price = "0.0";
  Position? currentPosition;
  bool statusEnable = false;
  final CarModel? carModel;
  double zoom = 19.151926040649414;
  DateTime currentTime = DateTime.now();
  DateFormat inputFormat = DateFormat('hh:mm');
  final TYPEPAGE type;

  OrderWashVM(this.carModel, this.type) {
    listenName = carModel?.licenseNumber ?? "";
    model = carModel?.model?.name ?? "";
    price = oCcy.format(carModel?.model?.type?.price ?? 0);
    controllerPickDate.text = "${currentTime.year}/${currentTime.month}/${currentTime.day}";
    // add 1 hour + 1 minutes

    // controllerTime.text = inputFormat.format(currentTime);
    notifyListeners();
  }

  @override
  Future<void> onInit() async {
    currentPosition ??= await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
    _getAddressFromLatLng();
    checkValidator();
  }

  void onMapCreated(GoogleMapController controller) async {
    mapController.complete(controller);
    currentPosition ??= await _determinePosition();
    controller.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          bearing: 0,
          target: LatLng(currentPosition?.latitude ?? 00, currentPosition?.longitude ?? 00),
          zoom: zoom,
        ),
      ),
    );
    _add(currentPosition, "Location");
    _getAddressFromLatLng();
    checkValidator();
  }

  void _add(Position? locationMarker, String key) {
    final MarkerId markerId = MarkerId(key);

    // creating a new MARKER
    final Marker marker = Marker(
      markerId: markerId,
      position: LatLng(
        locationMarker?.latitude ?? 0.0,
        locationMarker?.longitude ?? 0.0,
      ),
      infoWindow: InfoWindow(title: key, snippet: '*'),
      onTap: () {},
    );

    // adding a new marker to map
    markers[markerId] = marker;
    notifyListeners();
  }

  Future<CameraPosition> getInitialCameraPosition() async {
    var initialCameraPosition = CameraPosition(
      target: LatLng(currentPosition?.latitude ?? 16.047079, currentPosition?.longitude ?? 108.206230),
      zoom: zoom,
    );
    return initialCameraPosition;
  }

  Future<void> goToCurrentLocation() async {
    currentPosition ??= await _determinePosition();
    _getAddressFromLatLng();
    if (currentPosition != null) {
      CameraPosition currentLocation = CameraPosition(
        target: LatLng(currentPosition!.latitude, currentPosition!.longitude),
        zoom: zoom,
      );
      final GoogleMapController newController = await mapController.future;
      newController.animateCamera(CameraUpdate.newCameraPosition(currentLocation));
      notifyListeners();
      checkValidator();
    }
  }

  Future<void> _getAddressFromLatLng() async {
    Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
    currentPosition = position;
    await placemarkFromCoordinates(currentPosition?.latitude ?? 00, currentPosition?.longitude ?? 00).then((List<Placemark> placemarks) {
      String? area1;
      String? area2;
      String? area3;
      String? area4;
      String? area5;
      for (var element in placemarks) {
        area1 = element.thoroughfare.toString().isNotEmpty ? element.thoroughfare : '';
        area2 = element.subLocality.toString().isNotEmpty ? element.subLocality : '';
        area3 = element.subAdministrativeArea.toString().isNotEmpty ? element.subAdministrativeArea : '';
        area4 = element.administrativeArea.toString().isNotEmpty ? element.administrativeArea : '';
        area5 = element.country.toString().isNotEmpty ? element.country : '';
      }

      String address = '$area1 $area2 $area3 $area4 $area5 ';
      controllerAddress.text = address;
      checkValidator();
      notifyListeners();
      print(address);
    }).catchError((e) {
      debugPrint(e);
    });
  }

  Future<Position?> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Test if location services are enabled.
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }
    if (permission == LocationPermission.deniedForever) {
      // Permissions are denied forever, handle appropriately.
      return Future.error('Location permissions are permanently denied, we cannot request permissions.');
    }

    // When we reach here, permissions are granted and we can
    // continue accessing the position of the device.
    return await Geolocator.getCurrentPosition();
  }

  void onChangePickDate(String? value) {
    controllerPickDate.text = value!;
    notifyListeners();
  }

  void onChangeTime(String? value) {
    controllerTime.text = value!;
    notifyListeners();
  }

  void showDateDialog(BuildContext context) {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext context) => Container(
        height: 216,
        padding: const EdgeInsets.only(top: 6.0),
        // The Bottom margin is provided to align the popup above the system
        // navigation bar.
        margin: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        // Provide a background color for the popup.
        color: CupertinoColors.systemBackground.resolveFrom(context),
        // Use a SafeArea widget to avoid system overlaps.
        child: SafeArea(
          top: false,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      "",
                      style: TextStyle(color: AppColor.h444444, fontSize: 16, fontWeight: FontWeight.w700),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(8.0).copyWith(right: 20),
                      child: const Material(
                        color: Colors.transparent,
                        child: Text(
                          "Complete",
                          style: TextStyle(color: AppColor.h444444, fontSize: 16, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const Divider(
                height: 1,
                color: AppColor.h565C64,
              ),
              Expanded(
                child: CupertinoDatePicker(
                  initialDateTime: currentTime,
                  mode: CupertinoDatePickerMode.date,
                  use24hFormat: true,
                  minimumDate: currentTime,
                  // This is called when the user changes the time.
                  onDateTimeChanged: (DateTime newTime) {
                    currentTime = newTime;
                    controllerPickDate.text = "${newTime.year}/${newTime.month}/${newTime.day}";
                    notifyListeners();
                    checkValidator();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showTimeDialog(BuildContext context) {
    // currentTime = currentTime.add(const Duration(hours: 1, minutes: 15));
    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext context) => Container(
        height: 300,
        padding: const EdgeInsets.only(top: 6.0),
        // The Bottom margin is provided to align the popup above the system
        // navigation bar.
        margin: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        // Provide a background color for the popup.
        color: CupertinoColors.systemBackground.resolveFrom(context),
        // Use a SafeArea widget to avoid system overlaps.
        child: SafeArea(
          top: false,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      "",
                      style: TextStyle(color: AppColor.h444444, fontSize: 16, fontWeight: FontWeight.w700),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(8.0).copyWith(right: 20),
                      child: const Material(
                        color: Colors.transparent,
                        child: Text(
                          "Complete",
                          style: TextStyle(color: AppColor.h444444, fontSize: 16, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const Divider(
                height: 1,
                color: AppColor.h565C64,
              ),
              Expanded(
                child: CupertinoDatePicker(
                  initialDateTime: currentTime,
                  mode: CupertinoDatePickerMode.time,
                  use24hFormat: true,
                  minimumDate: DateTime.now().add(const Duration(hours: 1, minutes: 15)),
                  // This is called when the user changes the time.
                  onDateTimeChanged: (DateTime newTime) {
                    currentTime = newTime;
                    DateFormat inputFormat = DateFormat('HH:mm');
                    controllerTime.text = inputFormat.format(currentTime);
                    notifyListeners();
                    checkValidator();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showDateTimeDialog(BuildContext context) {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext context) => Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(),
              InkResponse(
                onTap: () {
                  Navigator.pop(context);
                },
                child: const Text(
                  "Great",
                  style: TextStyle(color: AppColor.h444444, fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
          Container(
            height: 216,
            padding: const EdgeInsets.only(top: 6.0),
            // The Bottom margin is provided to align the popup above the system
            // navigation bar.
            margin: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            // Provide a background color for the popup.
            color: CupertinoColors.systemBackground.resolveFrom(context),
            // Use a SafeArea widget to avoid system overlaps.
            child: SafeArea(
              top: false,
              child: CupertinoDatePicker(
                initialDateTime: currentTime,
                mode: CupertinoDatePickerMode.dateAndTime,
                use24hFormat: true,
                // This is called when the user changes the time.
                onDateTimeChanged: (DateTime newTime) {
                  controllerTime.text = "${newTime.hour}:${newTime.minute}";
                  notifyListeners();
                  checkValidator();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<bool> getMicrophonePermission() async {
    bool hasPermission = await speech.initialize(
      onError: (error) => print('Error initializing speech recognition: $error'),
    );
    return true;
  }

  void checkValidator() {
    if (type.name == TYPEPAGE.Instant.name) {
      if (controllerAddress.text.isNotEmpty && (currentPosition?.latitude ?? 0.0) != 0.0 && (currentPosition?.longitude ?? 0.0) != 0.0) {
        statusEnable = true;
      } else {
        statusEnable = false;
      }
    } else {
      if (controllerPickDate.text.isNotEmpty &&
          controllerAddress.text.isNotEmpty &&
          (currentPosition?.latitude ?? 0.0) != 0.0 &&
          (currentPosition?.longitude ?? 0.0) != 0.0 &&
          controllerTime.text.isNotEmpty) {
        statusEnable = true;
      } else {
        statusEnable = false;
      }
    }
    notifyListeners();
  }
}
