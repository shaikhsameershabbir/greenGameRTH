abstract class GreenGetAndViewResultState {}

class GreenResultLoadedInitial extends GreenGetAndViewResultState {}

class GreenResultLoaded extends GreenGetAndViewResultState {
  final List<Map<String, dynamic>> results;
  final int gameid;
  GreenResultLoaded({required this.results, required this.gameid});
  @override
  List<Object> get props => [results, gameid];
}

class GreenChakriResultLoaded extends GreenGetAndViewResultState {
  final List<Map<String, dynamic>> results;
  final int gameid;
  GreenChakriResultLoaded({required this.results, required this.gameid});
  @override
  List<Object> get props => [results, gameid];
}

class GreenChakriResultLoaded1 extends GreenGetAndViewResultState {
  final List<Map<String, dynamic>> results;
  final int gameid;
  GreenChakriResultLoaded1({required this.results, required this.gameid});
  @override
  List<Object> get props => [results, gameid];
}

class TimerAuthSocketError extends GreenGetAndViewResultState {
  final String errorMessage;
  TimerAuthSocketError(this.errorMessage);
}
