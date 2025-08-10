abstract class GreenWinnerState {}

class GreenWinnerInitial extends GreenWinnerState {}

class GreenWinnerUpdated extends GreenWinnerState {
  final String winner;
  final String xvalue;
  GreenWinnerUpdated(this.winner, this.xvalue);

  @override
  List<Object> get props => [winner, xvalue];
}

// class DasKaDamWinnerUpdated extends GreenWinnerState {
//   final String winner;
//   final String xvalue;
//   DasKaDamWinnerUpdated(this.winner, this.xvalue);

//   @override
//   List<Object> get props => [winner, xvalue];
// }

// class GoldenChakriWinnerUpdated extends GreenWinnerState {
//   final String winner;
//   final String xvalue;
//   GoldenChakriWinnerUpdated(this.winner, this.xvalue);

//   @override
//   List<Object> get props => [winner, xvalue];
// }
