import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nubiqta/core/feedback/haptic_service.dart';
import 'package:nubiqta/core/feedback/ui_feedback.dart';
import 'package:nubiqta/features/inventory/domain/entities/product.dart';
import 'package:nubiqta/features/inventory/domain/repositories/i_inventory_repository.dart';
import 'package:nubiqta/features/inventory/presentation/bloc/inventory_bloc.dart';
import 'package:nubiqta/features/inventory/presentation/models/product_form_result.dart';
import 'package:nubiqta/features/inventory/presentation/pages/product_form_page.dart';
import 'package:nubiqta/features/inventory/presentation/utils/inventory_error_localizer.dart';
import 'package:nubiqta/features/inventory/presentation/widgets/inventory_empty_state.dart';
import 'package:nubiqta/features/inventory/presentation/widgets/inventory_greeting_header.dart';
import 'package:nubiqta/features/inventory/presentation/widgets/inventory_search_field.dart';
import 'package:nubiqta/features/inventory/presentation/widgets/product_tile.dart';
import 'package:nubiqta/features/profile/domain/repositories/i_profile_repository.dart';
import 'package:nubiqta/l10n/l10n.dart';

/// Defines the InventoryPage type.
class InventoryPage extends StatefulWidget {
  /// Creates a InventoryPage.
  const InventoryPage({this.refreshTick = 0, super.key});

  /// Incrementing value used to trigger greeting refreshes.
  final int refreshTick;

  @override
  State<InventoryPage> createState() => _InventoryPageState();
}

class _InventoryPageState extends State<InventoryPage> {
  late final InventoryBloc _bloc;
  late Future<String?> _personNameFuture;
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _refreshPersonName();
    _bloc = InventoryBloc(
      repository: context.read<IInventoryRepository>(),
    )..add(const InventoryRequested());
  }

  @override
  void didUpdateWidget(covariant InventoryPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.refreshTick != widget.refreshTick) {
      _refreshPersonName();
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    unawaited(_bloc.close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocProvider.value(
      value: _bloc,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.inventoryTitle),
          actions: [
            IconButton(
              onPressed: () => _bloc.add(const InventoryRequested()),
              tooltip: MaterialLocalizations.of(
                context,
              ).refreshIndicatorSemanticLabel,
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        body: BlocConsumer<InventoryBloc, InventoryState>(
          listenWhen: (previous, current) {
            return previous.uiFeedback?.nonce != current.uiFeedback?.nonce;
          },
          listener: (context, state) {
            final feedback = state.uiFeedback;
            if (feedback == null) return;

            final message = inventoryFeedbackMessage(context, feedback.code);
            final style = switch (feedback.type) {
              InventoryUiFeedbackType.success => AppFeedbackStyle.success,
              InventoryUiFeedbackType.warning => AppFeedbackStyle.warning,
              InventoryUiFeedbackType.error => AppFeedbackStyle.error,
            };

            showAppSnackBar(context, message: message, style: style);
            unawaited(_triggerHaptic(feedback.type));
            _bloc.add(const InventoryFeedbackCleared());
          },
          builder: (context, state) {
            return Column(
              children: [
                InventoryGreetingHeader(personNameFuture: _personNameFuture),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 6),
                  child: InventorySearchField(
                    controller: _searchController,
                    hintText: l10n.inventorySearchHint,
                    onChanged: (value) {
                      _bloc.add(InventorySearchChanged(value));
                    },
                    onClear: () {
                      _searchController.clear();
                      _bloc.add(const InventorySearchChanged(''));
                    },
                  ),
                ),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 180),
                    child: _buildBody(context, state),
                  ),
                ),
              ],
            );
          },
        ),
        floatingActionButton: Padding(
          padding: const EdgeInsets.only(bottom: 104),
          child: FloatingActionButton.extended(
            onPressed: () => unawaited(_openForm()),
            icon: const Icon(Icons.add),
            label: Text(l10n.productCreateTitle),
          ),
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, InventoryState state) {
    final l10n = context.l10n;

    if (state.status == InventoryStatus.loading && state.items.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.items.isEmpty && state.searchQuery.trim().isEmpty) {
      return InventoryEmptyState(
        key: const ValueKey('empty_inventory'),
        icon: Icons.inventory_2_outlined,
        message: l10n.inventoryEmptyMessage,
        actionLabel: l10n.productCreateTitle,
        onActionTap: () => unawaited(_openForm()),
      );
    }

    if (state.items.isEmpty && state.searchQuery.trim().isNotEmpty) {
      return InventoryEmptyState(
        key: const ValueKey('empty_search'),
        icon: Icons.search_off_outlined,
        message: l10n.inventoryNoResultsMessage,
        actionLabel: l10n.actionCancel,
        onActionTap: () {
          _searchController.clear();
          _bloc.add(const InventorySearchChanged(''));
        },
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        _bloc.add(const InventoryRequested());
      },
      child: ListView.separated(
        key: const ValueKey('inventory_list'),
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(12, 6, 12, 200),
        itemCount: state.items.length,
        separatorBuilder: (context, index) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final product = state.items[index];

          return ProductTile(
            product: product,
            onTap: () => unawaited(_openForm(product: product)),
            onDelete: () => unawaited(_confirmDelete(product)),
            onIncrease: () {
              _bloc.add(
                InventoryStockAdjusted(
                  productId: product.id,
                  delta: 1,
                ),
              );
            },
            onDecrease: () {
              _bloc.add(
                InventoryStockAdjusted(
                  productId: product.id,
                  delta: -1,
                ),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _openForm({Product? product}) async {
    final result = await Navigator.of(context).push<ProductFormResult>(
      MaterialPageRoute<ProductFormResult>(
        builder: (_) => ProductFormPage(product: product),
      ),
    );

    if (result == null || !mounted) return;

    if (result.action == ProductFormAction.created &&
        result.optimisticProduct != null) {
      _bloc.add(
        InventoryProductCreatedOptimistic(result.optimisticProduct!),
      );
    }

    _showResultFeedback(result);
    _bloc.add(const InventoryRequested());
  }

  Future<void> _confirmDelete(Product product) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(l10n.inventoryDeleteConfirmTitle),
          content: Text(l10n.inventoryDeleteConfirmBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l10n.actionCancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l10n.actionDelete),
            ),
          ],
        );
      },
    );

    if ((confirmed ?? false) && mounted) {
      _bloc.add(InventoryProductDeleted(product.id));
    }
  }

  Future<void> _triggerHaptic(InventoryUiFeedbackType type) {
    final haptic = context.read<IHapticService>();

    return switch (type) {
      InventoryUiFeedbackType.success => haptic.success(),
      InventoryUiFeedbackType.warning => haptic.warning(),
      InventoryUiFeedbackType.error => haptic.error(),
    };
  }

  void _showResultFeedback(ProductFormResult result) {
    final haptic = context.read<IHapticService>();
    final code = switch (result.action) {
      ProductFormAction.created => 'product_created',
      ProductFormAction.updated => 'product_updated',
      ProductFormAction.deleted => 'product_deleted',
    };

    showAppSnackBar(
      context,
      message: inventoryFeedbackMessage(context, code),
      style: AppFeedbackStyle.success,
    );
    unawaited(haptic.success());
  }

  Future<String?> _loadPersonName(IProfileRepository repository) async {
    final profile = await repository.getProfile();
    final name = profile.personName.trim();
    if (name.isEmpty) return null;
    return name;
  }

  void _refreshPersonName() {
    _personNameFuture = _loadPersonName(
      context.read<IProfileRepository>(),
    );
  }
}
