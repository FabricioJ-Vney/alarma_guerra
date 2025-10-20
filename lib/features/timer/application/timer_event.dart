part of 'timer_bloc.dart';

/// The `sealed class TimerEvent` is defining a sealed class hierarchy for timer-related events in a
/// BLoC pattern. This means that all classes that extend `TimerEvent` must be defined in the same file,
/// ensuring that the BLoC knows about all possible events it can receive.
sealed class TimerEvent extends Equatable {
  const TimerEvent();

  @override
  List<Object> get props => [];
}

/// The `TimerStarted` class is an event that indicates the start of a timer with a specified duration.
final class TimerStarted extends TimerEvent {
  const TimerStarted({required this.duration});
  final int duration;
}

/// The `TimerPaused` class represents an event to pause the timer.
final class TimerPaused extends TimerEvent {
  const TimerPaused();
}

/// The `TimerResumed` class is an event that represents resuming a timer.
final class TimerResumed extends TimerEvent {
  const TimerResumed();
}

/// The `TimerReset` class is an event that represents resetting a timer.
final class TimerReset extends TimerEvent {
  const TimerReset();
}

/// The `TimerTicked` class in Dart is a timer event that carries the current duration of the timer.
final class TimerTicked extends TimerEvent {
  const TimerTicked({required this.duration});
  final int duration;

  @override
  List<Object> get props => [duration];
}
