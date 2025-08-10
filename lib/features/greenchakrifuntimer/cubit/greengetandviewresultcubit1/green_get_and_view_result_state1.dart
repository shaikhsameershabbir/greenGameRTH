abstract class GreenGetAndViewResultState1 {}

class GreenResultLoadedInitial1 extends GreenGetAndViewResultState1 {}

class GreenResultLoaded1 extends GreenGetAndViewResultState1 {
  final List<Map<String, dynamic>> results;
  final int gameid;
  GreenResultLoaded1({required this.results, required this.gameid});
  @override
  List<Object> get props => [results, gameid];
}

class TimerAuthSocketError extends GreenGetAndViewResultState1 {
  final String errorMessage;
  TimerAuthSocketError(this.errorMessage);
}
