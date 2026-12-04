/// Formats an amount as Bangladeshi Taka, e.g. 2500 -> ৳2,500, 215.5 -> ৳215.50
String formatTaka(double amount) {
  final isWhole = amount == amount.roundToDouble();
  final fixed = amount.toStringAsFixed(isWhole ? 0 : 2);
  final parts = fixed.split('.');
  final intPart = parts[0].replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => ',',
  );
  return parts.length > 1 ? '৳$intPart.${parts[1]}' : '৳$intPart';
}
