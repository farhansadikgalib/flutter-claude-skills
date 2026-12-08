import 'package:bloc_test/bloc_test.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skill_examples/dart_result_errors.dart';
import 'package:skill_examples/flutter_networking.dart';
import 'package:skill_examples/flutter_theming.dart';
import 'package:skill_examples/go_router_nav.dart';
import 'package:skill_examples/shared.dart';
import 'package:skill_examples/state_management_bloc.dart';

const item = Item(id: '1', name: 'Tea', imageUrl: '');

class FakeRepo implements CartRepo {
  FakeRepo({this.fails = false});
  final bool fails;
  @override
  Future<void> add(Item item) async {
    if (fails) throw const AppError('no');
  }

  @override
  Future<List<Item>> fetch() async => [item];
}

void main() {
  blocTest<CartCubit, CartState>(
    'adding an item loads the cart',
    build: () => CartCubit(FakeRepo()),
    act: (c) => c.add(item),
    expect: () => [isA<CartLoading>(), isA<CartLoaded>()],
  );

  blocTest<CartCubit, CartState>(
    'a failed add ends in CartFailed',
    build: () => CartCubit(FakeRepo(fails: true)),
    act: (c) => c.add(item),
    expect: () => [isA<CartLoading>(), isA<CartFailed>()],
  );

  test('a repository turns exceptions into Err', () async {
    final repo = ItemRepository((_) => throw const FormatException());
    expect(await repo.byId('1'), isA<Err<Item>>());
  });

  test('no response reads as a connection problem', () {
    final e = DioException(requestOptions: RequestOptions());
    expect(toAppError(e).message, contains('connection'));
  });

  testWidgets('a product route opens cold', (tester) async {
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    router.go('/product/42');
    await tester.pumpAndSettle();
    expect(find.text('Product 42'), findsOneWidget);
  });

  testWidgets('theme extension resolves', (tester) async {
    await tester.pumpWidget(
      MaterialApp(theme: buildTheme(Brightness.dark), home: const SavedLabel()),
    );
    expect(tester.takeException(), isNull);
  });
}
