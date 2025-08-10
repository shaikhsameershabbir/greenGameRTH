abstract class GetAndViewResultState1 {}

class ResultLoadedInitial1 extends GetAndViewResultState1 {}

class DasKaDamResultLoaded1 extends GetAndViewResultState1 {
  final List<Map<String, dynamic>> results;
  final int gameid;
  DasKaDamResultLoaded1({required this.results, required this.gameid});
  @override
  List<Object> get props => [results, gameid];
}

class TimerAuthSocketError extends GetAndViewResultState1 {
  final String errorMessage;
  TimerAuthSocketError(this.errorMessage);
}
