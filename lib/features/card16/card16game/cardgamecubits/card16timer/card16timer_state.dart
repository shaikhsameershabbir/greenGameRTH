abstract class Card16timerState {}

class Card16timerStateInitial extends Card16timerState {}

class Card16timerStateSocketConnected extends Card16timerState {}

class Card16timerStateUpdated extends Card16timerState {
  final int seconds;
  Card16timerStateUpdated(this.seconds);
}

class Card16timerStateDisconnected extends Card16timerState {}

class TimerAuthSocketError extends Card16timerState {
  final String errorMessage;
  TimerAuthSocketError(this.errorMessage);
}
