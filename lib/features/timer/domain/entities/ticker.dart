/// The Ticker class provides a stream of ticks that can be used to implement a timer.
class Ticker {
  const Ticker();

  /// The `ticker` function returns a stream of integers that emits a value every second, starting from
  /// the given number of `ticks` and counting down to 0.
  ///
  /// Args:
  ///   ticks (int): The `ticks` parameter is the starting number from which the ticker will count down.
  ///
  /// Returns:
  ///   A stream of integers is being returned.
  Stream<int> ticker({required int ticks}) {
    return Stream.periodic(const Duration(seconds: 1), (x) => ticks - x - 1)
        .take(ticks);
  }
}