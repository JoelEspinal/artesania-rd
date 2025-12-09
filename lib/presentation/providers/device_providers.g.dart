// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$referenceDevicesHash() => r'f10d097d96a8712ea523dab6b46ea73b54ca949a';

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
String _$currentDeviceInfoHash() => r'17a0a45edd45d5e8f46835b1277b12d2a3f33faa';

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
