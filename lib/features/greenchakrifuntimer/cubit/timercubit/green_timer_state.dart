part of 'green_timer_cubit.dart';

abstract class GreenTimerState {}

class GreenTimerInitial extends GreenTimerState {}

class GreenTimerAuthSocketConnected extends GreenTimerState {}

class GreenTimerUpdated extends GreenTimerState {
  final int seconds;
  GreenTimerUpdated(this.seconds);
}

class TimerAuthSocketDisconnected extends GreenTimerState {}

class TimerAuthSocketError extends GreenTimerState {
  final String errorMessage;
  TimerAuthSocketError(this.errorMessage);
}
