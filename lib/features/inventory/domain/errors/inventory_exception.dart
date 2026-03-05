/// Defines the InventoryException type.
class InventoryException implements Exception {
  /// Creates a InventoryException.
  InventoryException(this.code);

  /// Stores code.
  final String code;

  @override
  String toString() => 'InventoryException($code)';
}
