import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:lgp_field/features/visits/domain/entities/visit.dart';

class VisitMapPage extends StatefulWidget {
  final List<Visit> visits;

  const VisitMapPage({super.key, required this.visits});

  @override
  State<VisitMapPage> createState() => _VisitMapPageState();
}

class _VisitMapPageState extends State<VisitMapPage> {
  late GoogleMapController _mapController;
  final Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    _createMarkers();
  }

  @override
  void didUpdateWidget(covariant VisitMapPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.visits != widget.visits) {
      _createMarkers();
    }
  }

  void _createMarkers() {
    _markers.clear();
    for (final visit in widget.visits) {
      if (visit.latitude != null && visit.longitude != null) {
        _markers.add(
          Marker(
            markerId: MarkerId(visit.id),
            position: LatLng(visit.latitude!, visit.longitude!),
            infoWindow: InfoWindow(
              title: visit.clientName,
              snippet: visit.address,
              onTap: () {
                context.push('/visits/${visit.id}');
              },
            ),
            icon: BitmapDescriptor.defaultMarkerWithHue(
              _getMarkerHue(visit.status),
            ),
          ),
        );
      }
    }
    setState(() {});
  }

  double _getMarkerHue(VisitStatus status) {
    switch (status) {
      case VisitStatus.pending:
        return BitmapDescriptor.hueOrange;
      case VisitStatus.inProgress:
        return BitmapDescriptor.hueBlue;
      case VisitStatus.completed:
        return BitmapDescriptor.hueGreen;
      case VisitStatus.cancelled:
        return BitmapDescriptor.hueRed;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_markers.isEmpty) {
      return const Center(
        child: Text('No visits with location data to display.'),
      );
    }

    return GoogleMap(
      initialCameraPosition: CameraPosition(
        target: _markers.first.position,
        zoom: 12,
      ),
      markers: _markers,
      onMapCreated: (controller) {
        _mapController = controller;
        if (_markers.isNotEmpty) {
          // Fit bounds to show all markers
          _fitBounds();
        }
      },
      myLocationEnabled: true,
      myLocationButtonEnabled: true,
    );
  }

  void _fitBounds() {
    if (_markers.isEmpty) return;

    double minLat = _markers.first.position.latitude;
    double maxLat = _markers.first.position.latitude;
    double minLng = _markers.first.position.longitude;
    double maxLng = _markers.first.position.longitude;

    for (final marker in _markers) {
      final lat = marker.position.latitude;
      final lng = marker.position.longitude;
      if (lat < minLat) minLat = lat;
      if (lat > maxLat) maxLat = lat;
      if (lng < minLng) minLng = lng;
      if (lng > maxLng) maxLng = lng;
    }

    _mapController.animateCamera(
      CameraUpdate.newLatLngBounds(
        LatLngBounds(
          southwest: LatLng(minLat, minLng),
          northeast: LatLng(maxLat, maxLng),
        ),
        50, // padding
      ),
    );
  }
}
