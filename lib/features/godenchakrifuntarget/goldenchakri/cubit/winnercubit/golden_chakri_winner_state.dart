abstract class GoldenChakriWinnerState {}

class GoldenChakriWinnerInitial extends GoldenChakriWinnerState {}

class GoldenChakriWinnerUpdated extends GoldenChakriWinnerState {
  final String winner;
  final String xvalue;
  GoldenChakriWinnerUpdated(this.winner, this.xvalue);

  @override
  List<Object> get props => [winner, xvalue];
}

class GoldenChakriWinnerAt54THSecondState extends GoldenChakriWinnerState {
  final String winner;
  final String xvalue;
  GoldenChakriWinnerAt54THSecondState(this.winner, this.xvalue);

  @override
  List<Object> get props => [winner, xvalue];
}
