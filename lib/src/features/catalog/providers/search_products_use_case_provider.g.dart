// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_products_use_case_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(searchProductsUseCase)
final searchProductsUseCaseProvider = SearchProductsUseCaseProvider._();

final class SearchProductsUseCaseProvider
    extends
        $FunctionalProvider<
          SearchProductsUseCase,
          SearchProductsUseCase,
          SearchProductsUseCase
        >
    with $Provider<SearchProductsUseCase> {
  SearchProductsUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'searchProductsUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$searchProductsUseCaseHash();

  @$internal
  @override
  $ProviderElement<SearchProductsUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SearchProductsUseCase create(Ref ref) {
    return searchProductsUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SearchProductsUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SearchProductsUseCase>(value),
    );
  }
}

String _$searchProductsUseCaseHash() =>
    r'968746b727d9c4186179618db253024c3e0c59d5';
