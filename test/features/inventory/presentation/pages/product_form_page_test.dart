import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nubiqta/core/feedback/haptic_service.dart';
import 'package:nubiqta/features/inventory/domain/entities/product.dart';
import 'package:nubiqta/features/inventory/domain/repositories/i_inventory_repository.dart';
import 'package:nubiqta/features/inventory/presentation/models/product_form_result.dart';
import 'package:nubiqta/features/inventory/presentation/pages/product_form_page.dart';
import 'package:nubiqta/l10n/l10n.dart';

class _FakeInventoryRepository implements IInventoryRepository {
  final List<Product> _items = [];
  int _nextId = 1;

  @override
  Future<int> create(ProductDraft draft) async {
    final now = DateTime.now();
    final id = _nextId++;
    _items.add(
      Product(
        id: id,
        name: draft.name,
        quantity: draft.quantity,
        minimumStock: draft.minimumStock,
        costPrice: draft.costPrice,
        salePrice: draft.salePrice,
        createdAt: now,
        updatedAt: now,
      ),
    );
    return id;
  }

  @override
  Future<void> delete(int productId) async {
    _items.removeWhere((item) => item.id == productId);
  }

  @override
  Future<List<Product>> list({String? query}) async {
    return _items;
  }

  @override
  Future<void> update(Product product) async {
    final index = _items.indexWhere((item) => item.id == product.id);
    _items[index] = product;
  }

  @override
  Future<double> adjustStock({
    required int productId,
    required double delta,
  }) async {
    final index = _items.indexWhere((item) => item.id == productId);
    final updated = _items[index].copyWith(
      quantity: _items[index].quantity + delta,
    );
    _items[index] = updated;
    return updated.quantity;
  }
}

class _FakeHapticService implements IHapticService {
  int warningCount = 0;

  @override
  Future<void> error() async {}

  @override
  Future<void> selection() async {}

  @override
  Future<void> success() async {}

  @override
  Future<void> warning() async {
    warningCount++;
  }
}

void main() {
  Future<void> tapSaveButton(WidgetTester tester) async {
    const saveButtonKey = Key('productFormSaveButton');
    final saveButton = find.byKey(saveButtonKey);
    await tester.scrollUntilVisible(
      saveButton,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    final button = tester.widget<FilledButton>(saveButton);
    final onPressed = button.onPressed;
    expect(onPressed, isNotNull);
    onPressed!.call();
    await tester.pumpAndSettle();
  }

  testWidgets('shows strict validation errors', (tester) async {
    final inventoryRepository = _FakeInventoryRepository();
    final hapticService = _FakeHapticService();

    await tester.pumpWidget(
      MultiRepositoryProvider(
        providers: [
          RepositoryProvider<IInventoryRepository>.value(
            value: inventoryRepository,
          ),
          RepositoryProvider<IHapticService>.value(value: hapticService),
        ],
        child: const MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ProductFormPage(),
        ),
      ),
    );

    await tester.enterText(
      find.byType(TextFormField).at(0),
      List.filled(81, 'X').join(),
    );
    await tester.enterText(find.byType(TextFormField).at(1), '1.1234');
    await tapSaveButton(tester);

    expect(
      find.text('Product name cannot exceed 80 characters.'),
      findsOneWidget,
    );
    expect(find.text('Use up to 3 decimal places.'), findsOneWidget);
    expect(hapticService.warningCount, 1);
  });

  testWidgets('returns created result when saving a valid product', (
    tester,
  ) async {
    final inventoryRepository = _FakeInventoryRepository();
    final hapticService = _FakeHapticService();
    ProductFormResult? result;

    await tester.pumpWidget(
      MultiRepositoryProvider(
        providers: [
          RepositoryProvider<IInventoryRepository>.value(
            value: inventoryRepository,
          ),
          RepositoryProvider<IHapticService>.value(value: hapticService),
        ],
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) {
              return Scaffold(
                body: Center(
                  child: FilledButton(
                    onPressed: () async {
                      result = await Navigator.of(context)
                          .push<ProductFormResult>(
                            MaterialPageRoute<ProductFormResult>(
                              builder: (_) => const ProductFormPage(),
                            ),
                          );
                    },
                    child: const Text('Open'),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'Rice');
    await tester.enterText(find.byType(TextFormField).at(1), '10.5');
    await tester.enterText(find.byType(TextFormField).at(2), '4.2');
    await tester.enterText(find.byType(TextFormField).at(3), '7.8');
    await tapSaveButton(tester);

    expect(result, isNotNull);
    expect(result?.action, ProductFormAction.created);
    expect(result?.productName, 'Rice');
  });
}
