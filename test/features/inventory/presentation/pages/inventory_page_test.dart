import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nubiqta/core/feedback/haptic_service.dart';
import 'package:nubiqta/features/inventory/domain/entities/product.dart';
import 'package:nubiqta/features/inventory/domain/repositories/i_inventory_repository.dart';
import 'package:nubiqta/features/inventory/presentation/pages/inventory_page.dart';
import 'package:nubiqta/features/profile/domain/entities/user_profile.dart';
import 'package:nubiqta/features/profile/domain/repositories/i_profile_repository.dart';
import 'package:nubiqta/l10n/l10n.dart';

class _FakeInventoryRepository implements IInventoryRepository {
  _FakeInventoryRepository(this._items);

  final List<Product> _items;

  @override
  Future<int> create(ProductDraft draft) async => 1;

  @override
  Future<void> delete(int productId) async {
    _items.removeWhere((item) => item.id == productId);
  }

  @override
  Future<List<Product>> list({String? query}) async =>
      List<Product>.from(_items);

  @override
  Future<void> update(Product product) async {}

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

class _FakeProfileRepository implements IProfileRepository {
  _FakeProfileRepository({required this.personName});

  String personName;

  @override
  Future<UserProfile> getProfile() async {
    return UserProfile(personName: personName);
  }

  @override
  Future<void> saveProfile(UserProfile profile) async {
    personName = profile.personName;
  }
}

void main() {
  testWidgets('shows negative stock label and warning feedback on adjust', (
    tester,
  ) async {
    final now = DateTime(2026);
    final items = [
      Product(
        id: 1,
        name: 'Sugar',
        quantity: 0,
        minimumStock: 1,
        costPrice: 2,
        salePrice: 3,
        createdAt: now,
        updatedAt: now,
      ),
    ];

    final inventoryRepository = _FakeInventoryRepository(items);
    final hapticService = _FakeHapticService();
    final profileRepository = _FakeProfileRepository(personName: 'Ana');

    await tester.pumpWidget(
      MultiRepositoryProvider(
        providers: [
          RepositoryProvider<IInventoryRepository>.value(
            value: inventoryRepository,
          ),
          RepositoryProvider<IHapticService>.value(value: hapticService),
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

    await tester.tap(find.byTooltip('Decrease stock').first);
    await tester.pumpAndSettle();

    expect(find.text('Negative stock'), findsOneWidget);
    expect(find.text('Stock updated and now is negative.'), findsOneWidget);
    expect(hapticService.warningCount, 1);
  });

  testWidgets('refreshes greeting when refreshTick changes', (tester) async {
    final inventoryRepository = _FakeInventoryRepository(const []);
    final hapticService = _FakeHapticService();
    final profileRepository = _FakeProfileRepository(personName: 'Ana');
    final refreshTick = ValueNotifier<int>(0);

    await tester.pumpWidget(
      MultiRepositoryProvider(
        providers: [
          RepositoryProvider<IInventoryRepository>.value(
            value: inventoryRepository,
          ),
          RepositoryProvider<IHapticService>.value(value: hapticService),
          RepositoryProvider<IProfileRepository>.value(
            value: profileRepository,
          ),
        ],
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ValueListenableBuilder<int>(
            valueListenable: refreshTick,
            builder: (context, tick, child) {
              return InventoryPage(refreshTick: tick);
            },
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();
    expect(find.textContaining('Ana'), findsOneWidget);

    profileRepository.personName = 'Carlos';
    refreshTick.value = 1;
    await tester.pumpAndSettle();

    expect(find.textContaining('Carlos'), findsOneWidget);
    expect(find.textContaining('Ana'), findsNothing);
  });
}
