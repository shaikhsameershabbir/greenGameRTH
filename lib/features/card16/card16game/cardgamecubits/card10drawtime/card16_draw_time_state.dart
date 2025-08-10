abstract class Card16DrawTimeState {}

class Card16DrawTimeInitial extends Card16DrawTimeState {}

class Card16DrawTimeLoaded extends Card16DrawTimeState {
  final String drawTime;
  final String drawDate;
  Card16DrawTimeLoaded(this.drawTime, this.drawDate);
  @override
  List<Object> get props => [drawTime, drawDate];
}

class DrawTimeSocketError extends Card16DrawTimeState {
  final String errorMessage;
  DrawTimeSocketError(this.errorMessage);
}
