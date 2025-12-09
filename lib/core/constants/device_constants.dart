import 'package:flutter/material.dart';
import '../../domain/entities/device_info.dart';

class DeviceConstants {
  static const List<DeviceInfo> referenceDevices = [
    // --- Latest Hardware (iPhone 15 Series) ---
    DeviceInfo(
      name: 'iPhone 15 Pro Max',
      screenSize: Size(430, 932),
      orientation: Orientation.portrait,
      pixelRatio: 3.0,
    ),
    DeviceInfo(
      name: 'iPhone 15 Pro',
      screenSize: Size(393, 852),
      orientation: Orientation.portrait,
      pixelRatio: 3.0,
    ),
    DeviceInfo(
      name: 'iPhone 15 Plus',
      screenSize: Size(430, 932),
      orientation: Orientation.portrait,
      pixelRatio: 3.0,
    ),
    DeviceInfo(
      name: 'iPhone 15',
      screenSize: Size(393, 852),
      orientation: Orientation.portrait,
      pixelRatio: 3.0,
    ),

    // --- Modern Updates (iPhone 14/13/12) ---
    DeviceInfo(
      name: 'iPhone 14 Pro Max',
      screenSize: Size(430, 932),
      orientation: Orientation.portrait,
      pixelRatio: 3.0,
    ),
    DeviceInfo(
        name: 'iPhone 14 Pro',
        screenSize: Size(393, 852),
        orientation: Orientation.portrait,
        pixelRatio: 3.0),
    DeviceInfo(
      name: 'iPhone 14 Plus',
      screenSize: Size(428, 926),
      orientation: Orientation.portrait,
      pixelRatio: 3.0,
    ),
    DeviceInfo(
      name: 'iPhone 14',
      screenSize: Size(390, 844),
      orientation: Orientation.portrait,
      pixelRatio: 3.0,
    ),
    DeviceInfo(
      name: 'iPhone 13 Pro Max',
      screenSize: Size(428, 926),
      orientation: Orientation.portrait,
      pixelRatio: 3.0,
    ),
    DeviceInfo(
      name: 'iPhone 13 / 13 Pro',
      screenSize: Size(390, 844),
      orientation: Orientation.portrait,
      pixelRatio: 3.0,
    ),
    DeviceInfo(
      name: 'iPhone 13 Mini',
      // Logical width often 360 or 375 depending on scale, usually 375 on X-like
      // Actually 13 mini is 375x812 in some contexts but physical points are 360x780.
      // 12 mini / 13 mini: 375 x 812 is standard for X/XS.
      // Let's stick to standard Flutter break points:
      // iPhone 13 mini: 375 x 812 is iPhone X. Mini is 360 x 780.
      // HOWEVER, let's use the 375x812 for X / XS / 11 Pro as "Supported Older"
      // and 360x780 for Mini.
      // Correction: 12 Mini / 13 Mini are 360 x 780 points.
      screenSize: Size(360, 780),
      orientation: Orientation.portrait,
      pixelRatio: 3.0,
    ),

    // --- Supported Older Hardware (iOS 17 Compatible) ---
    DeviceInfo(
      name: 'iPhone 12 Pro Max',
      screenSize: Size(428, 926),
      orientation: Orientation.portrait,
      pixelRatio: 3.0,
    ),
    DeviceInfo(
      name: 'iPhone 12 / 12 Pro',
      screenSize: Size(390, 844),
      orientation: Orientation.portrait,
      pixelRatio: 3.0,
    ),
    DeviceInfo(
      name: 'iPhone 11 Pro Max / XS Max',
      screenSize: Size(414, 896),
      orientation: Orientation.portrait,
      pixelRatio: 3.0,
    ),
    DeviceInfo(
      name: 'iPhone 11 / XR',
      screenSize: Size(414, 896),
      orientation: Orientation.portrait,
      pixelRatio: 2.0,
    ),
    DeviceInfo(
      name: 'iPhone 11 Pro / XS / X',
      screenSize: Size(375, 812),
      orientation: Orientation.portrait,
      pixelRatio: 3.0,
    ),
    DeviceInfo(
        name: 'iPhone SE (3rd gen)',
        screenSize: Size(375, 667),
        orientation: Orientation.portrait,
        pixelRatio: 2.0),

    // --- Android References ---
    DeviceInfo(
        name: 'Pixel 7',
        screenSize: Size(412, 915),
        orientation: Orientation.portrait,
        pixelRatio: 2.6),
    DeviceInfo(
      name: 'Samsung Galaxy S22 Ultra',
      screenSize: Size(385, 854), // Approximation
      orientation: Orientation.portrait,
      pixelRatio: 2.6, // Varies
    ),

    // --- Tablets ---
    DeviceInfo(
        name: 'iPad Mini (6th gen)',
        screenSize: Size(744, 1133),
        orientation: Orientation.portrait,
        pixelRatio: 2.0),
    DeviceInfo(
        name: 'iPad Pro 12.9" (6th gen)',
        screenSize: Size(1024, 1366),
        orientation: Orientation.portrait,
        pixelRatio: 2.0),

    // --- Common Breakpoints (Landscape) ---
    DeviceInfo(
      name: 'Compact Landscape (Small Phones)',
      screenSize: Size(667, 375), // iPhone SE
      orientation: Orientation.landscape,
      pixelRatio: 2.0,
    ),
    DeviceInfo(
      name: 'Large Landscape (Max Phones)',
      screenSize: Size(932, 430), // iPhone Pro Max
      orientation: Orientation.landscape,
      pixelRatio: 3.0,
    ),
    DeviceInfo(
      name: 'Tablet Landscape (iPad Mini)',
      screenSize: Size(1133, 744),
      orientation: Orientation.landscape,
      pixelRatio: 2.0,
    ),
    DeviceInfo(
      name: 'Desktop / Large Tablet Landscape',
      screenSize: Size(1366, 1024),
      orientation: Orientation.landscape,
      pixelRatio: 2.0,
    ),
  ];
}
