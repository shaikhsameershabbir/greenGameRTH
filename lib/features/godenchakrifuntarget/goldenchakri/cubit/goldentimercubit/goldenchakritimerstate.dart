abstract class Goldenchakritimerstate {}

class GoldenchakritimerstateInitial extends Goldenchakritimerstate {}

class TimerAuthSocketConnected extends Goldenchakritimerstate {}

class GoldenchakritimerstateUpdated extends Goldenchakritimerstate {
  final int seconds;
  GoldenchakritimerstateUpdated(this.seconds);
}

class TimerAuthSocketDisconnected extends Goldenchakritimerstate {}

class BetPlacedState extends Goldenchakritimerstate {}

class TimerAuthSocketError extends Goldenchakritimerstate {
  final String errorMessage;
  TimerAuthSocketError(this.errorMessage);
}
