// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_listing_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(productListingRepository)
final productListingRepositoryProvider = ProductListingRepositoryProvider._();

final class ProductListingRepositoryProvider
    extends
        $FunctionalProvider<
          ProductListingRepository,
          ProductListingRepository,
          ProductListingRepository
        >
    with $Provider<ProductListingRepository> {
  ProductListingRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productListingRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productListingRepositoryHash();

  @$internal
  @override
  $ProviderElement<ProductListingRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ProductListingRepository create(Ref ref) {
    return productListingRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProductListingRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProductListingRepository>(value),
    );
  }
}

String _$productListingRepositoryHash() =>
    r'8f09d7fafcb85e6a5532e327d61fa0f74fa088f3';
