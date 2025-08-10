abstract class Card12ClaimTicketState {}

class Card12ClaimTicketStateInitial extends Card12ClaimTicketState {}

class Card12ClaimTicketStateLoaded extends Card12ClaimTicketState {
  Map<String, dynamic> winnerData;

  Card12ClaimTicketStateLoaded(this.winnerData);
  @override
  List<Object> get props => [winnerData];
}

class TimerAuthSocketError extends Card12ClaimTicketState {
  final String errorMessage;
  TimerAuthSocketError(this.errorMessage);
}
