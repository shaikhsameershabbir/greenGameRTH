abstract class Card12timerState {}

class Card12timerStateInitial extends Card12timerState {}

class Card12timerStateSocketConnected extends Card12timerState {}

class Card12timerStateUpdated extends Card12timerState {
  final int seconds;
  Card12timerStateUpdated(this.seconds);
}

class Card12timerStateDisconnected extends Card12timerState {}

class TimerAuthSocketError extends Card12timerState {
  final String errorMessage;
  TimerAuthSocketError(this.errorMessage);
}
