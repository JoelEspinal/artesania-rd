// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$referenceDevicesHash() => r'761d036be99197f6f0c2fb5df270c5c1a0a4958a';

/// See also [referenceDevices].
@ProviderFor(referenceDevices)
final referenceDevicesProvider = AutoDisposeProvider<List<DeviceInfo>>.internal(
  referenceDevices,
  name: r'referenceDevicesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$referenceDevicesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ReferenceDevicesRef = AutoDisposeProviderRef<List<DeviceInfo>>;
String _$currentDeviceInfoHash() => r'cb5372c147f2b75027d5d8ee85bdf81406535ace';

/// Provides the current device information.
/// This must be initialized or updated from the UI layer (MediaQuery).
///
/// Copied from [CurrentDeviceInfo].
@ProviderFor(CurrentDeviceInfo)
final currentDeviceInfoProvider =
    AutoDisposeNotifierProvider<CurrentDeviceInfo, DeviceInfo>.internal(
  CurrentDeviceInfo.new,
  name: r'currentDeviceInfoProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$currentDeviceInfoHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$CurrentDeviceInfo = AutoDisposeNotifier<DeviceInfo>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
