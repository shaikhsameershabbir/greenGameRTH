abstract class GreenDrawTimeState {}

class GreenDrawTimeInitial extends GreenDrawTimeState {}

class GreenDrawTimeLoaded extends GreenDrawTimeState {
  final String drawTime;
  final String drawDate;
  GreenDrawTimeLoaded(this.drawTime, this.drawDate);
  @override
  List<Object> get props => [drawTime, drawDate];
}

class GreenDrawTimeSocketError extends GreenDrawTimeState {
  final String errorMessage;
  GreenDrawTimeSocketError(this.errorMessage);
}
