import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:softwar_project/core/theme/app_colors.dart';
import 'package:softwar_project/core/theme/app_text_styles.dart';
import 'package:softwar_project/features/provider/listings/pickup_request_screen.dart';

class HungerSpotScreen extends StatefulWidget {
  const HungerSpotScreen({super.key});

  @override
  State<HungerSpotScreen> createState() => _HungerSpotScreenState();
}

class _HungerSpotScreenState extends State<HungerSpotScreen> {
  GoogleMapController? _mapController;
  LatLng _selectedLocation = const LatLng(31.9539, 35.9106); // عمان
  String _locationText = '43 Wallaby Way, Amman';
  bool _spotConfirmed = false;

  final Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    _markers.add(
      Marker(
        markerId: const MarkerId('selected'),
        position: _selectedLocation,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange),
      ),
    );
  }

  Future<void> _useCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return;

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return;
    }

    Position position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
    );

    final newLocation = LatLng(position.latitude, position.longitude);

    setState(() {
      _selectedLocation = newLocation;
      _locationText =
          '${position.latitude.toStringAsFixed(4)}, ${position.longitude.toStringAsFixed(4)}';
      _markers.clear();
      _markers.add(
        Marker(
          markerId: const MarkerId('selected'),
          position: newLocation,
          icon: BitmapDescriptor.defaultMarkerWithHue(
              BitmapDescriptor.hueOrange),
        ),
      );
    });

    _mapController?.animateCamera(
      CameraUpdate.newLatLngZoom(newLocation, 15),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 16.h),

            // AppBar
            Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Padding(
                    padding: EdgeInsets.only(left: 16.w),
                    child: Icon(
                      Icons.arrow_back_ios,
                      color: AppColors.primary,
                      size: 24.sp,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  'Hungerspot',
                  style: appText(
                    size: 24.sp,
                    color: const Color(0xFF1E1E1E),
                    font: 'dongle',
                    weight: FontWeight.w700,
                  ).copyWith(height: 1),
                ),
                const Spacer(),
                SizedBox(width: 40.w),
              ],
            ),

            SizedBox(height: 12.h),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Text(
                'pin your spot in the navigation map',
                style: appText(
                  size: 16.sp,
                  color: const Color(0xFF1E1E1E),
                  font: 'dongle',
                  weight: FontWeight.w700,
                ).copyWith(height: 1),
              ),
            ),

            SizedBox(height: 12.h),

            // Search Bar
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Container(
                height: 48.h,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(color: AppColors.orange, width: 2),
                ),
                child: Row(
                  children: [
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Text(
                        _locationText,
                        style: appText(
                          size: 14.sp,
                          color: const Color(0xFF1E1E1E),
                          font: 'alata',
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      onPressed: _useCurrentLocation,
                      icon: Icon(
                        Icons.tune,
                        color: AppColors.orange,
                        size: 22.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 12.h),

            // Map
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: GoogleMap(
                    initialCameraPosition: CameraPosition(
                      target: _selectedLocation,
                      zoom: 13,
                    ),
                    markers: _markers,
                    onMapCreated: (controller) {
                      _mapController = controller;
                    },
                    onTap: (latLng) {
                      setState(() {
                        _selectedLocation = latLng;
                        _locationText =
                            '${latLng.latitude.toStringAsFixed(4)}, ${latLng.longitude.toStringAsFixed(4)}';
                        _markers.clear();
                        _markers.add(
                          Marker(
                            markerId: const MarkerId('selected'),
                            position: latLng,
                            icon: BitmapDescriptor.defaultMarkerWithHue(
                                BitmapDescriptor.hueOrange),
                          ),
                        );
                        _spotConfirmed = false;
                      });
                    },
                  ),
                ),
              ),
            ),

            SizedBox(height: 16.h),

            // Confirm Button
            Center(
              child: Container(
                width: 306.w,
                height: 56.h,
                decoration: BoxDecoration(
                  color: AppColors.orange,
                  borderRadius: BorderRadius.circular(50.r),
                ),
                child: ElevatedButton(
                  onPressed: () {
                    setState(() => _spotConfirmed = true);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const PickupRequestScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50.r),
                    ),
                  ),
                  child: Text(
                    'confirm spot',
                    style: appText(
                      size: 22.sp,
                      color: AppColors.white,
                      font: 'dongle',
                      weight: FontWeight.w700,
                    ).copyWith(height: 1),
                  ),
                ),
              ),
            ),

            SizedBox(height: 8.h),

            if (_spotConfirmed)
              Text(
                'your spot is confirmed !',
                style: appText(
                  size: 16.sp,
                  color: const Color(0xFF1E1E1E),
                  font: 'dongle',
                  weight: FontWeight.w700,
                ).copyWith(height: 1),
              ),

            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }
}