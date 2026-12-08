/// Mock data for the weekly spin popup (Figma section 24572:1865).
class SpinMock {
  /// Prototype: the wheel always stops on "50 PP" (the only result designed).
  static const prizePoints = 50;
  static const previousBalance = 1670;
  static const newBalance = previousBalance + prizePoints;

  /// 1670 → "1,670".
  static String format(int value) =>
      value.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => ',');
}
