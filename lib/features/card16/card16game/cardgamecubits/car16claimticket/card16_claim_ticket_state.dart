abstract class Card16ClaimTicketState {}

class Card16ClaimTicketStateInitial extends Card16ClaimTicketState {}

class Card16ClaimTicketStateLoaded extends Card16ClaimTicketState {
  Map<String, dynamic> winnerData;

  Card16ClaimTicketStateLoaded(this.winnerData);
  @override
  List<Object> get props => [winnerData];
}

class TimerAuthSocketError extends Card16ClaimTicketState {
  final String errorMessage;
  TimerAuthSocketError(this.errorMessage);
}
