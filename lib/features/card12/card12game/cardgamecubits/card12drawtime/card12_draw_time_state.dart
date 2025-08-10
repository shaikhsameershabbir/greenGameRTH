abstract class Card12DrawTimeState {}

class Card12DrawTimeInitial extends Card12DrawTimeState {}

class Card12DrawTimeLoaded extends Card12DrawTimeState {
  final String drawTime;
  final String drawDate;
  Card12DrawTimeLoaded(this.drawTime, this.drawDate);
  @override
  List<Object> get props => [drawTime, drawDate];
}

class DrawTimeSocketError extends Card12DrawTimeState {
  final String errorMessage;
  DrawTimeSocketError(this.errorMessage);
}
