import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:nubiqta/core/feedback/haptic_service.dart';
import 'package:nubiqta/features/inventory/domain/entities/product.dart';
import 'package:nubiqta/features/inventory/domain/repositories/i_inventory_repository.dart';
import 'package:nubiqta/features/inventory/presentation/pages/inventory_page.dart';
import 'package:nubiqta/features/profile/domain/entities/user_profile.dart';
import 'package:nubiqta/features/profile/domain/repositories/i_profile_repository.dart';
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
    return List<Product>.from(_items);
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
    final current = _items[index];
    final updated = current.copyWith(quantity: current.quantity + delta);
    _items[index] = updated;
    return updated.quantity;
  }
}

class _FakeHapticService implements IHapticService {
  @override
  Future<void> error() async {}

  @override
  Future<void> selection() async {}

  @override
  Future<void> success() async {}

  @override
  Future<void> warning() async {}
}

class _FakeProfileRepository implements IProfileRepository {
  @override
  Future<UserProfile> getProfile() async {
    return const UserProfile(personName: 'Ana');
  }

  @override
  Future<void> saveProfile(UserProfile profile) async {}
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('create product and adjust stock to negative with feedback', (
    tester,
  ) async {
    final inventoryRepository = _FakeInventoryRepository();
    final profileRepository = _FakeProfileRepository();

    await tester.pumpWidget(
      MultiRepositoryProvider(
        providers: [
          RepositoryProvider<IInventoryRepository>.value(
            value: inventoryRepository,
          ),
          RepositoryProvider<IHapticService>.value(value: _FakeHapticService()),
          RepositoryProvider<IProfileRepository>.value(
            value: profileRepository,
          ),
        ],
        child: const MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: InventoryPage(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'Rice');
    await tester.enterText(find.byType(TextFormField).at(1), '0');
    await tester.enterText(find.byType(TextFormField).at(2), '1');
    await tester.enterText(find.byType(TextFormField).at(3), '2');
    final saveButton = find.byKey(const Key('productFormSaveButton'));
    await tester.scrollUntilVisible(
      saveButton,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    expect(find.text('Product created successfully.'), findsOneWidget);
    expect(find.text('Rice'), findsOneWidget);

    await tester.tap(find.byTooltip('Decrease stock').first);
    await tester.pumpAndSettle();

    expect(find.text('Negative stock'), findsOneWidget);
    expect(find.text('Stock updated and now is negative.'), findsOneWidget);
  });
}
