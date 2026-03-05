import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nubiqta/core/feedback/haptic_service.dart';
import 'package:nubiqta/core/feedback/ui_feedback.dart';
import 'package:nubiqta/features/inventory/domain/entities/product.dart';
import 'package:nubiqta/features/inventory/domain/errors/inventory_exception.dart';
import 'package:nubiqta/features/inventory/domain/repositories/i_inventory_repository.dart';
import 'package:nubiqta/features/inventory/presentation/models/product_form_result.dart';
import 'package:nubiqta/features/inventory/presentation/utils/inventory_error_localizer.dart';
import 'package:nubiqta/features/inventory/presentation/validators/product_form_validator.dart';
import 'package:nubiqta/features/inventory/presentation/widgets/product_form_view.dart';
import 'package:nubiqta/l10n/l10n.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Defines the ProductFormPage type.
class ProductFormPage extends StatefulWidget {
  /// Creates a ProductFormPage.
  const ProductFormPage({this.product, super.key});

  /// Stores product.
  final Product? product;

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _quantityController = TextEditingController();
  final _costPriceController = TextEditingController();
  final _salePriceController = TextEditingController();
  final _minimumStockController = TextEditingController();
  final _imagePicker = ImagePicker();

  bool _saving = false;
  String? _imagePath;

  bool get _isEditing => widget.product != null;

  @override
  void initState() {
    super.initState();

    final product = widget.product;
    if (product == null) return;

    _nameController.text = product.name;
    _quantityController.text = _toDisplayValue(product.quantity);
    _costPriceController.text = _toDisplayValue(product.costPrice);
    _salePriceController.text = _toDisplayValue(product.salePrice);
    _minimumStockController.text = product.minimumStock != null
        ? _toDisplayValue(product.minimumStock!)
        : '';
    _imagePath = product.imagePath;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _quantityController.dispose();
    _costPriceController.dispose();
    _salePriceController.dispose();
    _minimumStockController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return ProductFormView(
      title: _isEditing ? l10n.productEditTitle : l10n.productCreateTitle,
      showDeleteAction: _isEditing,
      deleteTooltip: l10n.productDelete,
      formKey: _formKey,
      nameController: _nameController,
      quantityController: _quantityController,
      minimumStockController: _minimumStockController,
      costPriceController: _costPriceController,
      salePriceController: _salePriceController,
      imagePath: _imagePath,
      saving: _saving,
      nameValidator: (value) {
        return ProductFormValidator.validateName(context, value);
      },
      quantityValidator: (value) {
        return ProductFormValidator.validateQuantity(context, value);
      },
      minimumStockValidator: (value) {
        return ProductFormValidator.validateMinimumStock(context, value);
      },
      costPriceValidator: (value) {
        return ProductFormValidator.validateCostPrice(context, value);
      },
      salePriceValidator: (value) {
        return ProductFormValidator.validateSalePrice(context, value);
      },
      onCameraTap: _saving
          ? null
          : () => unawaited(_pickImage(ImageSource.camera)),
      onGalleryTap: _saving
          ? null
          : () => unawaited(_pickImage(ImageSource.gallery)),
      onRemoveImageTap: _saving || _imagePath == null ? null : _removeImage,
      onSaveTap: () => unawaited(_save()),
      onDeleteTap: _saving ? null : () => unawaited(_delete()),
    );
  }

  Future<void> _save() async {
    if (_saving) return;
    if (!_validateForm()) return;

    final repository = context.read<IInventoryRepository>();
    final quantity = ProductFormValidator.parseRequiredQuantity(
      _quantityController.text,
    );
    final costPrice = ProductFormValidator.parseRequiredCostPrice(
      _costPriceController.text,
    );
    final salePrice = ProductFormValidator.parseRequiredSalePrice(
      _salePriceController.text,
    );
    final minimumStock = ProductFormValidator.parseOptionalMinimumStock(
      _minimumStockController.text,
    );

    setState(() => _saving = true);

    final productName = _nameController.text.trim();
    final now = DateTime.now();

    try {
      if (_isEditing) {
        final product = widget.product!;
        final updatedProduct = product.copyWith(
          name: productName,
          quantity: quantity,
          minimumStock: minimumStock,
          costPrice: costPrice,
          salePrice: salePrice,
          imagePath: _imagePath,
          updatedAt: now,
        );
        await repository.update(updatedProduct);
        _closeWithResult(
          ProductFormResult(
            action: ProductFormAction.updated,
            productName: productName,
            optimisticProduct: updatedProduct,
          ),
        );
      } else {
        final id = await repository.create(
          ProductDraft(
            name: productName,
            quantity: quantity,
            costPrice: costPrice,
            salePrice: salePrice,
            minimumStock: minimumStock,
            imagePath: _imagePath,
          ),
        );
        final createdProduct = Product(
          id: id,
          name: productName,
          quantity: quantity,
          minimumStock: minimumStock,
          costPrice: costPrice,
          salePrice: salePrice,
          imagePath: _imagePath,
          createdAt: now,
          updatedAt: now,
        );
        _closeWithResult(
          ProductFormResult(
            action: ProductFormAction.created,
            productName: productName,
            optimisticProduct: createdProduct,
          ),
        );
      }
    } on InventoryException catch (error) {
      if (!mounted) return;
      showAppSnackBar(
        context,
        message: inventoryFeedbackMessage(context, error.code),
        style: AppFeedbackStyle.error,
      );
      unawaited(context.read<IHapticService>().error());
      setState(() => _saving = false);
    }
  }

  Future<void> _delete() async {
    final product = widget.product;
    if (product == null || _saving) return;

    final l10n = context.l10n;
    final repository = context.read<IInventoryRepository>();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(l10n.productDeleteConfirmTitle),
          content: Text(l10n.productDeleteConfirmBody),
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

    if (confirmed != true || !mounted) return;

    setState(() => _saving = true);

    try {
      await repository.delete(product.id);
      _closeWithResult(
        ProductFormResult(
          action: ProductFormAction.deleted,
          productName: product.name,
        ),
      );
    } on InventoryException catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      showAppSnackBar(
        context,
        message: inventoryFeedbackMessage(context, error.code),
        style: AppFeedbackStyle.error,
      );
      await context.read<IHapticService>().error();
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final pickedFile = await _imagePicker.pickImage(source: source);
      if (pickedFile == null) return;

      final persistedPath = await _persistImageFile(pickedFile);
      if (!mounted) return;

      setState(() => _imagePath = persistedPath);
      await context.read<IHapticService>().selection();
    } on Exception {
      if (!mounted) return;
      showAppSnackBar(
        context,
        message: context.l10n.errorImagePickFailed,
        style: AppFeedbackStyle.error,
      );
      await context.read<IHapticService>().error();
    }
  }

  Future<String> _persistImageFile(XFile file) async {
    final appDirectory = await getApplicationDocumentsDirectory();
    final imagesDirectory = Directory(
      p.join(appDirectory.path, 'product_images'),
    );

    if (!imagesDirectory.existsSync()) {
      imagesDirectory.createSync(recursive: true);
    }

    final extension = p.extension(file.path).toLowerCase();
    final imageExtension = extension.isEmpty ? '.jpg' : extension;
    final fileName =
        'product_${DateTime.now().millisecondsSinceEpoch}$imageExtension';
    final destinationPath = p.join(imagesDirectory.path, fileName);
    final copiedFile = File(file.path).copySync(destinationPath);

    return copiedFile.path;
  }

  void _removeImage() {
    setState(() => _imagePath = null);
    unawaited(context.read<IHapticService>().selection());
  }

  bool _validateForm() {
    final formState = _formKey.currentState;
    if (formState == null || formState.validate()) {
      return true;
    }

    showAppSnackBar(
      context,
      message: context.l10n.feedbackFixFormErrors,
      style: AppFeedbackStyle.warning,
    );
    unawaited(context.read<IHapticService>().warning());
    return false;
  }

  void _closeWithResult(ProductFormResult result) {
    if (!mounted) return;
    Navigator.of(context).pop(result);
  }

  String _toDisplayValue(double value) {
    final fixed = value.toStringAsFixed(3);
    return fixed.replaceFirst(RegExp(r'\.?0+$'), '');
  }
}
