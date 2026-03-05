import 'package:equatable/equatable.dart';

/// Defines the Product type.
class Product extends Equatable {
  /// Creates a Product.
  const Product({
    required this.id,
    required this.name,
    required this.quantity,
    required this.minimumStock,
    required this.costPrice,
    required this.salePrice,
    required this.createdAt,
    required this.updatedAt,
    this.imagePath,
  });

  /// Stores id.
  final int id;

  /// Stores name.
  final String name;

  /// Stores quantity.
  final double quantity;

  /// Stores minimum Stock.
  final double? minimumStock;

  /// Stores cost Price.
  final double costPrice;

  /// Stores sale Price.
  final double salePrice;

  /// Stores created At.
  final DateTime createdAt;

  /// Stores updated At.
  final DateTime updatedAt;

  /// Stores image Path.
  final String? imagePath;

  static const _unset = Object();

  /// Returns is Negative Stock.
  bool get isNegativeStock => quantity < 0;

  /// Returns is Low Stock.
  bool get isLowStock => minimumStock != null && quantity <= minimumStock!;

  /// Copy With.
  Product copyWith({
    int? id,
    String? name,
    double? quantity,
    Object? minimumStock = _unset,
    double? costPrice,
    double? salePrice,
    Object? imagePath = _unset,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      minimumStock: identical(minimumStock, _unset)
          ? this.minimumStock
          : minimumStock as double?,
      costPrice: costPrice ?? this.costPrice,
      salePrice: salePrice ?? this.salePrice,
      imagePath: identical(imagePath, _unset)
          ? this.imagePath
          : imagePath as String?,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    quantity,
    minimumStock,
    costPrice,
    salePrice,
    imagePath,
    createdAt,
    updatedAt,
  ];
}

/// Defines the ProductDraft type.
class ProductDraft extends Equatable {
  /// Creates a ProductDraft.
  const ProductDraft({
    required this.name,
    required this.quantity,
    required this.costPrice,
    required this.salePrice,
    this.minimumStock,
    this.imagePath,
  });

  /// Stores name.
  final String name;

  /// Stores quantity.
  final double quantity;

  /// Stores cost Price.
  final double costPrice;

  /// Stores sale Price.
  final double salePrice;

  /// Stores minimum Stock.
  final double? minimumStock;

  /// Stores image Path.
  final String? imagePath;

  @override
  List<Object?> get props => [
    name,
    quantity,
    costPrice,
    salePrice,
    minimumStock,
    imagePath,
  ];
}
