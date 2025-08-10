abstract class Card12ViewResultState {}

class Card12ViewResultStateInitial extends Card12ViewResultState {}

class Card12ViewResultStateLoaded extends Card12ViewResultState {
  final List<Map<String, dynamic>> results;
  final int gameid;
  Card12ViewResultStateLoaded({required this.results, required this.gameid});
  @override
  List<Object> get props => [results, gameid];
}

class TimerAuthSocketError extends Card12ViewResultState {
  final String errorMessage;
  TimerAuthSocketError(this.errorMessage);
}
