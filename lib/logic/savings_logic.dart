import '../config.dart';
import '../models/saving_entry.dart';

int totalSavings(List<SavingEntry> items) =>
    items.fold(0, (sum, e) => sum + e.depositAmount);

int remainingTarget(List<SavingEntry> items, {int target = savingsTarget}) {
  final left = target - totalSavings(items);
  return left < 0 ? 0 : left;
}

/// 0.0 - 1.0
double progressFraction(List<SavingEntry> items, {int target = savingsTarget}) {
  if (target <= 0) return 0;
  return (totalSavings(items) / target).clamp(0.0, 1.0);
}

String formatRupiah(int value) {
  final s = value.abs().toString();
  final b = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write('.');
    b.write(s[i]);
  }
  return '${value < 0 ? '-' : ''}Rp $b';
}
