import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/constants/device_constants.dart';
import '../../domain/entities/device_info.dart';

part 'device_providers.g.dart';

@riverpod
List<DeviceInfo> referenceDevices(Ref ref) {
  return DeviceConstants.referenceDevices;
}

/// Provides the current device information.
/// This must be initialized or updated from the UI layer (MediaQuery).
@riverpod
class CurrentDeviceInfo extends _$CurrentDeviceInfo {
  @override
  DeviceInfo build() {
    // Default initial value, updated by generic observer or widget
    return DeviceInfo.genericMobile();
  }

  void updateInfo(DeviceInfo info) {
    // state = info;
    info;
  }
}
