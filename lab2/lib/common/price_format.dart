String formatPrice(double price, String currency) {
  const symbols = {'USD': '\$', 'EUR': '€', 'MDL': 'L'};
  final symbol = symbols[currency] ?? currency;
  return '$symbol ${price.toStringAsFixed(2)}';
}