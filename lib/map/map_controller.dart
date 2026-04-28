import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapController extends GetxController {
  GoogleMapController? googleMapController;

  // Initial map position: Dhaka
  final LatLng initialPosition = const LatLng(23.8103, 90.4125);

  // Observable marker set
  final RxSet<Marker> markers = <Marker>{}.obs;

  // Observable current location
  final Rxn<LatLng> currentLocation = Rxn<LatLng>();

  // Called when Google Map is created
  void onMapCreated(GoogleMapController controller) {
    googleMapController = controller;
  }

  // Get user's current location
  Future<void> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check location service
    serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      Get.snackbar(
        'Location Disabled',
        'Please enable location service',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // Check location permission
    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      Get.snackbar(
        'Permission Denied',
        'Location permission is required',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (permission == LocationPermission.deniedForever) {
      Get.snackbar(
        'Permission Denied Forever',
        'Please enable location permission from settings',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // Get current position
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    LatLng userLatLng = LatLng(position.latitude, position.longitude);

    currentLocation.value = userLatLng;

    // Add marker on current location
    addMarker(
      userLatLng,
      title: 'My Location',
      snippet: 'You are here',
    );

    // Move camera to current location
    moveCamera(userLatLng);
  }

  // Move camera to selected position
  void moveCamera(LatLng position) {
    googleMapController?.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: position,
          zoom: 18,
        ),
      ),
    );
  }

  // Add marker dynamically
  void addMarker(
    LatLng position, {
    String title = 'Selected Location',
    String snippet = 'Marker added here',
  
  }) {
    final marker = Marker(
      markerId: MarkerId(position.toString()),
      position: position,
      infoWindow: InfoWindow(
        title: title,
        snippet: snippet,
      ),
    );

    markers.add(marker);
  }

  // Called when user taps on map
  void onMapTap(LatLng position) {
    addMarker(position);
    moveCamera(position);
  }

  @override
  void onClose() {
    googleMapController?.dispose();
    super.onClose();
  }
}