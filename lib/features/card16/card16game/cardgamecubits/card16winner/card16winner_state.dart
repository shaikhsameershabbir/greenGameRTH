abstract class Card16winnerState {}

class Card16winnerStateInitial extends Card16winnerState {}

class Card16winnerStateUpdated extends Card16winnerState {
  final String winner;
  final String xvalue;
  Card16winnerStateUpdated(this.winner, this.xvalue);

  @override
  List<Object> get props => [winner, xvalue];
}
