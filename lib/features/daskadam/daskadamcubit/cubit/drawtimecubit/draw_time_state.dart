abstract class DasKaDamDrawTimeState {}

class DrawTimeInitial extends DasKaDamDrawTimeState {}

class DasKaDamDrawTimeLoaded extends DasKaDamDrawTimeState {
  final String drawTime;
  final String drawDate;
  DasKaDamDrawTimeLoaded(this.drawTime, this.drawDate);
  @override
  List<Object> get props => [drawTime, drawDate];
}

class DrawTimeSocketError extends DasKaDamDrawTimeState {
  final String errorMessage;
  DrawTimeSocketError(this.errorMessage);
}
