import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'map_controller.dart';

class MapScreen extends StatelessWidget {
  MapScreen({super.key});

  final MapController mapController = Get.put(MapController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: const Text('Google Map with GetX'),
      //   centerTitle: true,
      // ),
      body: Obx(
        () => GoogleMap(
          // Called when map is ready
          onMapCreated: mapController.onMapCreated,

          // // First position when map opens
          initialCameraPosition: CameraPosition(
            target: mapController.initialPosition,
            zoom: 14,
          ),

          //Map type and UI settings
          mapType: MapType.normal,
          myLocationEnabled: false,
          zoomControlsEnabled: false,
          compassEnabled: false,

          //onCameraMove: (mapController.moveCamera.value),

          // // Show all dynamic markers
          // ignore: invalid_use_of_protected_member
          markers: mapController.markers.value,

          // // Add marker by tapping on map
          // onTap: mapController.onMapTap,

          // // Show user's current location blue dot
          // myLocationEnabled: true,

          // // Show current location button
          // myLocationButtonEnabled: true,

          // // Enable zoom buttons
          // zoomControlsEnabled: true,

          // // Normal map style
          // mapType: MapType.normal,
        ),
      ),

      // floatingActionButton: FloatingActionButton.extended(
      //   onPressed: () {
      //     mapController.getCurrentLocation();
      //   },
      //   icon: const Icon(Icons.my_location),
      //   label: const Text('My Location'),
      // ),
    );
  }
}
