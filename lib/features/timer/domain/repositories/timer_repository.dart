/// The `TimerRepository` abstract class defines the interface for a timer repository that provides a
/// stream of ticks.
abstract class TimerRepository {
  /// The `ticker` function returns a stream of integers.
  Stream<int> ticker({required int ticks});
}
