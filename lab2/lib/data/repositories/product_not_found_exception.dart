class ProductNotFoundException implements Exception {
  final String id;

  const ProductNotFoundException(this.id);

  @override
  String toString() => 'No details available for product $id.';
}