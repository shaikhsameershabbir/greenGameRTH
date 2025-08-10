abstract class Card12winnerState {}

class Card12winnerStateInitial extends Card12winnerState {}

class Card12winnerStateUpdated extends Card12winnerState {
  final String winner;
  final String xvalue;
  Card12winnerStateUpdated(this.winner, this.xvalue);

  @override
  List<Object> get props => [winner, xvalue];
}
