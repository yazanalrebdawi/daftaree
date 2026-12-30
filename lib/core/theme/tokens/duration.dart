/// Motion durations. Access by importing the theme barrel.
class UIDuration {
  const UIDuration();

  static const Duration toast = Duration(seconds: 2);

  Duration get fast => const Duration(milliseconds: 150);
  Duration get normal => const Duration(milliseconds: 250);
  Duration get slow => const Duration(milliseconds: 400);
}
