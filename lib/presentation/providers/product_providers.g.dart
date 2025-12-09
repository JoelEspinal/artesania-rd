// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$productRepositoryHash() => r'a6e0a48d21a36a3f6a9a60daedc312c54c3b6664';

/// See also [productRepository].
@ProviderFor(productRepository)
final productRepositoryProvider =
    AutoDisposeProvider<IProductRepository>.internal(
      productRepository,
      name: r'productRepositoryProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$productRepositoryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ProductRepositoryRef = AutoDisposeProviderRef<IProductRepository>;
String _$similarProductsHash() => r'9f5a4aaa0820b18d344f362b4856d2978677f021';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [similarProducts].
@ProviderFor(similarProducts)
const similarProductsProvider = SimilarProductsFamily();

/// See also [similarProducts].
class SimilarProductsFamily extends Family<AsyncValue<List<Product>>> {
  /// See also [similarProducts].
  const SimilarProductsFamily();

  /// See also [similarProducts].
  SimilarProductsProvider call(String productId) {
    return SimilarProductsProvider(productId);
  }

  @override
  SimilarProductsProvider getProviderOverride(
    covariant SimilarProductsProvider provider,
  ) {
    return call(provider.productId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'similarProductsProvider';
}

/// See also [similarProducts].
class SimilarProductsProvider extends AutoDisposeFutureProvider<List<Product>> {
  /// See also [similarProducts].
  SimilarProductsProvider(String productId)
    : this._internal(
        (ref) => similarProducts(ref as SimilarProductsRef, productId),
        from: similarProductsProvider,
        name: r'similarProductsProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$similarProductsHash,
        dependencies: SimilarProductsFamily._dependencies,
        allTransitiveDependencies:
            SimilarProductsFamily._allTransitiveDependencies,
        productId: productId,
      );

  SimilarProductsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.productId,
  }) : super.internal();

  final String productId;

  @override
  Override overrideWith(
    FutureOr<List<Product>> Function(SimilarProductsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: SimilarProductsProvider._internal(
        (ref) => create(ref as SimilarProductsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        productId: productId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<Product>> createElement() {
    return _SimilarProductsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is SimilarProductsProvider && other.productId == productId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, productId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin SimilarProductsRef on AutoDisposeFutureProviderRef<List<Product>> {
  /// The parameter `productId` of this provider.
  String get productId;
}

class _SimilarProductsProviderElement
    extends AutoDisposeFutureProviderElement<List<Product>>
    with SimilarProductsRef {
  _SimilarProductsProviderElement(super.provider);

  @override
  String get productId => (origin as SimilarProductsProvider).productId;
}

String _$productControllerHash() => r'420f17249226451a54378e74ebb3ee97d10dea33';

/// See also [ProductController].
@ProviderFor(ProductController)
final productControllerProvider =
    AutoDisposeAsyncNotifierProvider<ProductController, List<Product>>.internal(
      ProductController.new,
      name: r'productControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$productControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$ProductController = AutoDisposeAsyncNotifier<List<Product>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
