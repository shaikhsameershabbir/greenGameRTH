abstract class GoldenGetAndViewResultState {}

class GoldenResultLoadedInitial extends GoldenGetAndViewResultState {}

class GoldenResultLoaded extends GoldenGetAndViewResultState {
  final List<Map<String, dynamic>> results;
  final int gameid;
  GoldenResultLoaded({required this.results, required this.gameid});
  @override
  List<Object> get props => [results, gameid];
}

class GoldenChakriResultLoaded extends GoldenGetAndViewResultState {
  final List<Map<String, dynamic>> results;
  final int gameid;
  GoldenChakriResultLoaded({required this.results, required this.gameid});
  @override
  List<Object> get props => [results, gameid];
}

class GoldenChakriResultLoaded1 extends GoldenGetAndViewResultState {
  final List<Map<String, dynamic>> results;
  final int gameid;
  GoldenChakriResultLoaded1({required this.results, required this.gameid});
  @override
  List<Object> get props => [results, gameid];
}

class TimerAuthSocketError extends GoldenGetAndViewResultState {
  final String errorMessage;
  TimerAuthSocketError(this.errorMessage);
}
