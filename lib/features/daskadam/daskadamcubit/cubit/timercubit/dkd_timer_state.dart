abstract class DasKaDamTimerState {}

class DaskaDamTimerInitial extends DasKaDamTimerState {}

class TimerAuthSocketConnected extends DasKaDamTimerState {}

class DasKaDamTimerUpdated extends DasKaDamTimerState {
  final int seconds;
  DasKaDamTimerUpdated(this.seconds);
}

class TimerAuthSocketDisconnected extends DasKaDamTimerState {}

class TimerAuthSocketError extends DasKaDamTimerState {
  final String errorMessage;
  TimerAuthSocketError(this.errorMessage);
}
