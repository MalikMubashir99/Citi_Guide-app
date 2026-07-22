import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:location/location.dart';
import 'package:http/http.dart' as http;
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:citi_guide/Constants/constants.dart';

class MapPage extends StatefulWidget {
  final double latitudeDetected;
  final double longitudeDetected;

  const MapPage({
    super.key,
    required this.latitudeDetected,
    required this.longitudeDetected,
  });

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  final MapController _mapController = MapController();
  final Location _locationController = Location();

  late LatLng _pDestination;
  LatLng? _currentP;

  List<LatLng> routePoints = [];
  bool _followMe = false;
  bool _polylineFetching = false;
  Timer? _polylineTimer;
  StreamSubscription<LocationData>? _locationSub;
  bool _firstLocationReceived = false;

  @override
  void initState() {
    super.initState();

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    _pDestination = LatLng(
      widget.latitudeDetected,
      widget.longitudeDetected,
    );

    _requestLocationPermission();
    getLocationUpdates();
  }

  @override
  void dispose() {
    _locationSub?.cancel();
    _polylineTimer?.cancel();
    super.dispose();
  }

  Future<void> _requestLocationPermission() async {
    PermissionStatus permission = await _locationController.hasPermission();

    if (permission == PermissionStatus.denied) {
      permission = await _locationController.requestPermission();
    }
  }

  // ─── Camera: destination ──────────────────────────────────────────────────
  void _cameraToDestination() {
    _mapController.move(_pDestination, 15);
  }

  // ─── Camera: current location follow ─────────────────────────────────────
  void _cameraToCurrentPosition(LatLng pos) {
    if (!_followMe) return;
    _mapController.move(pos, 17);
  }

  // ─── Camera: Overview ─────────────────────────────────────────────────────
  void _showOverview() {
    if (_currentP == null) return;

    final minLat = _currentP!.latitude < _pDestination.latitude
        ? _currentP!.latitude
        : _pDestination.latitude;
    final minLng = _currentP!.longitude < _pDestination.longitude
        ? _currentP!.longitude
        : _pDestination.longitude;
    final maxLat = _currentP!.latitude > _pDestination.latitude
        ? _currentP!.latitude
        : _pDestination.latitude;
    final maxLng = _currentP!.longitude > _pDestination.longitude
        ? _currentP!.longitude
        : _pDestination.longitude;

    final bounds = LatLngBounds(
      LatLng(minLat, minLng),
      LatLng(maxLat, maxLng),
    );

    setState(() => _followMe = false);

    _mapController.fitCamera(
      CameraFit.bounds(
        bounds: bounds,
        padding: const EdgeInsets.all(80),
      ),
    );
  }

  // ─── Location Updates ─────────────────────────────────────────────────────
  Future<void> getLocationUpdates() async {
    bool serviceEnabled = await _locationController.serviceEnabled();

    if (!serviceEnabled) {
      serviceEnabled = await _locationController.requestService();
      if (!serviceEnabled) return;
    }

    PermissionStatus permissionGranted = await _locationController.hasPermission();

    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await _locationController.requestPermission();
      if (permissionGranted != PermissionStatus.granted) {
        return;
      }
    }

    _locationSub = _locationController.onLocationChanged.listen((location) {
      if (location.latitude == null || location.longitude == null) {
        return;
      }

      final pos = LatLng(
        location.latitude!,
        location.longitude!,
      );

      setState(() {
        _currentP = pos;
      });

      if (!_firstLocationReceived) {
        _firstLocationReceived = true;
        _fetchPolylineNow();
      }

      if (_followMe) {
        _mapController.move(pos, 17);
      }
    });
  }

  // ─── Polyline: immediate fetch ────────────────────────────────────────────
  Future<void> _fetchPolylineNow() async {
    if (_polylineFetching) return;

    _polylineFetching = true;
    final coords = await getPolylinePoints();
    _polylineFetching = false;

    if (mounted) {
      setState(() {
        routePoints = coords;
      });
    }

    _startPolylineTimer();
  }

  void _startPolylineTimer() {
    _polylineTimer?.cancel();
    _polylineTimer = Timer.periodic(const Duration(seconds: 15), (_) async {
      if (_polylineFetching) return;

      _polylineFetching = true;
      final coords = await getPolylinePoints();
      _polylineFetching = false;

      if (mounted) {
        setState(() {
          routePoints = coords;
        });
      }
    });
  }

  // ─── Polyline fetch ───────────────────────────────────────────────────────
  Future<List<LatLng>> getPolylinePoints() async {
    if (_currentP == null) {
      return [];
    }

    final url =
        "https://router.project-osrm.org/route/v1/driving/"
        "${_currentP!.longitude},${_currentP!.latitude};"
        "${_pDestination.longitude},${_pDestination.latitude}"
        "?overview=full&geometries=geojson";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final coordinates = data["routes"][0]["geometry"]["coordinates"];

      return coordinates.map<LatLng>((e) {
        return LatLng(e[1], e[0]);
      }).toList();
    }

    return [];
  }

  void generatePolylineFromPoints(List<LatLng> coords) {
    if (coords.isEmpty || !mounted) return;

    setState(() {
      routePoints = coords;
    });

    debugPrint("Polyline Generated");
  }

  // ─── Reusable floating button style ──────────────────────────────────────
  Widget _floatingCircleButton({
    required IconData icon,
    required VoidCallback onTap,
    Color iconColor = Colors.black87,
    Color bgColor = Colors.white,
    double size = 40,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: bgColor,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.18),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: FaIcon(
          icon,
          color: iconColor,
          size: size * 0.5,
        ),
      ),
    );
  }

  // ─── Build ────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final double topPadding = MediaQuery.of(context).padding.top;

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // ── Full screen OpenStreetMap ───────────────────────────────
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _pDestination,
              initialZoom: 15,
              onTap: (tapPosition, point) {
                // Dismiss keyboard or handle tap if needed
              },
            ),
            children: [
              TileLayer(
                urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                userAgentPackageName: "com.example.citi_guide",
              ),
              MarkerLayer(
                markers: [
                  // Current Location Marker
                  if (_currentP != null)
                    Marker(
                      point: _currentP!,
                      width: 40,
                      height: 40,
                      child: const FaIcon(
                        FontAwesomeIcons.locationDot,
                        color: Constants.secondaryColor,
                        size: 40,
                      ),
                    ),
                  // Destination Marker
                  Marker(
                    point: _pDestination,
                    width: 40,
                    height: 40,
                    child: const FaIcon(
                      FontAwesomeIcons.mapPin,
                      color: Color(0xFFFF6B35), // Vibrant orange/red for destination
                      size: 40,
                    ),
                  ),
                ],
              ),
              PolylineLayer(
                polylines: [
                  Polyline(
                    points: routePoints,
                    strokeWidth: 5,
                    color: Constants.secondaryColor,
                  ),
                ],
              ),
            ],
          ),

          // ── Top bar: back button + title ─────────────────────────
          Positioned(
            top: topPadding + 10,
            left: 12,
            right: 12,
            child: Row(
              children: [
                // Back button
                _floatingCircleButton(
                  icon: FontAwesomeIcons.arrowLeft,
                  onTap: () => Navigator.pop(context),
                  iconColor: Constants.textPrimaryColor,
                  size: 42,
                ),
                const SizedBox(width: 10),
                // Title pill
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        const FaIcon(
                          FontAwesomeIcons.locationDot,
                          color: Color(0xFFFF6B35),
                          size: 18,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          "Destination",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Constants.textPrimaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── Right side FABs ───────────────────────────────────────
          Positioned(
            right: 12,
            bottom: 40,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Overview
                _floatingCircleButton(
                  icon: FontAwesomeIcons.maximize,
                  onTap: _showOverview,
                  iconColor: Constants.textPrimaryColor,
                  size: 44,
                ),
                const SizedBox(height: 10),

                // Destination
                _floatingCircleButton(
                  icon: FontAwesomeIcons.locationDot,
                  onTap: _cameraToDestination,
                  iconColor: const Color(0xFFFF6B35),
                  size: 44,
                ),
                const SizedBox(height: 10),

                // Follow Me
                GestureDetector(
                  onTap: () {
                    setState(() => _followMe = true);
                    if (_currentP != null) {
                      _cameraToCurrentPosition(_currentP!);
                    }
                  },
                  child: Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: _followMe ? Constants.secondaryColor : Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: FaIcon(
                      _followMe
                          ? FontAwesomeIcons.locationCrosshairs
                          : FontAwesomeIcons.locationCrosshairs,
                      color: _followMe ? Colors.white : Constants.textPrimaryColor,
                      size: 26,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}