abstract class GetAndViewResultState {}

class ResultLoadedInitial extends GetAndViewResultState {}

class ResultLoaded extends GetAndViewResultState {
  final List<Map<String, dynamic>> results;
  final int gameid;
  ResultLoaded({required this.results, required this.gameid});
  @override
  List<Object> get props => [results, gameid];
}

class TimerAuthSocketError extends GetAndViewResultState {
  final String errorMessage;
  TimerAuthSocketError(this.errorMessage);
}
