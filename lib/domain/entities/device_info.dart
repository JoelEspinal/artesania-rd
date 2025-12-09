import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'device_info.freezed.dart';

@freezed
class DeviceInfo with _$DeviceInfo {
  const factory DeviceInfo({
    required String name,
    required Size screenSize,
    required Orientation orientation,
    required double pixelRatio,
  }) = _DeviceInfo;
  
  // Helper to standard device definitions
  factory DeviceInfo.genericMobile() => const DeviceInfo(
      name: 'Generic Mobile', 
      screenSize: Size(393, 852), // iPhone 14-ish
      orientation: Orientation.portrait, 
      pixelRatio: 3.0
  );
  
}
