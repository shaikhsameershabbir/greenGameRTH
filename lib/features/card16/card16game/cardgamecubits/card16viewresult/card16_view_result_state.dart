abstract class Card16ViewResultState {}

class Card16ViewResultStateInitial extends Card16ViewResultState {}

class Card16ViewResultStateLoaded extends Card16ViewResultState {
  final List<Map<String, dynamic>> results;
  final int gameid;
  Card16ViewResultStateLoaded({required this.results, required this.gameid});
  @override
  List<Object> get props => [results, gameid];
}

class TimerAuthSocketError extends Card16ViewResultState {
  final String errorMessage;
  TimerAuthSocketError(this.errorMessage);
}
