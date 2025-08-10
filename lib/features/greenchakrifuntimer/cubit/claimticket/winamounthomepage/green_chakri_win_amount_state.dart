abstract class GreenChakriWinAmountState {}

class GreenChakriWinAmountStateInitial extends GreenChakriWinAmountState {}

class GreenChakriWinAmountStateLoaded extends GreenChakriWinAmountState {
  String winAmount;

  GreenChakriWinAmountStateLoaded(this.winAmount);
  @override
  List<Object> get props => [winAmount];
}

class GreenChakriResetWinAmountLoaded extends GreenChakriWinAmountState {
  String winAmount;

  GreenChakriResetWinAmountLoaded(this.winAmount);
  @override
  List<Object> get props => [winAmount];
}

class TimerAuthSocketError extends GreenChakriWinAmountState {
  final String errorMessage;
  TimerAuthSocketError(this.errorMessage);
}
