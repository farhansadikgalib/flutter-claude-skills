// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'state_management_riverpod.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(cartRepo)
final cartRepoProvider = CartRepoProvider._();

final class CartRepoProvider
    extends $FunctionalProvider<CartRepo, CartRepo, CartRepo>
    with $Provider<CartRepo> {
  CartRepoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cartRepoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cartRepoHash();

  @$internal
  @override
  $ProviderElement<CartRepo> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CartRepo create(Ref ref) {
    return cartRepo(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CartRepo value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CartRepo>(value),
    );
  }
}

String _$cartRepoHash() => r'6f2b4fbde04f0d7ff40002ecf53e5656b281c929';

@ProviderFor(Cart)
final cartProvider = CartProvider._();

final class CartProvider extends $AsyncNotifierProvider<Cart, List<Item>> {
  CartProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cartProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cartHash();

  @$internal
  @override
  Cart create() => Cart();
}

String _$cartHash() => r'c9a39e3019f16086b9faa475c114b53088c9ac35';

abstract class _$Cart extends $AsyncNotifier<List<Item>> {
  FutureOr<List<Item>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Item>>, List<Item>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Item>>, List<Item>>,
              AsyncValue<List<Item>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
