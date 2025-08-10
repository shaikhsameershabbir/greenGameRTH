abstract class GreenChakriClaimTicketState {}

class GrenClaimTicketInitial extends GreenChakriClaimTicketState {}

class GreenClaimTicketLoaded extends GreenChakriClaimTicketState {
  Map<String, dynamic> winnerData;

  GreenClaimTicketLoaded(this.winnerData);
  @override
  List<Object> get props => [winnerData];
}

class TimerAuthSocketError extends GreenChakriClaimTicketState {
  final String errorMessage;
  TimerAuthSocketError(this.errorMessage);
}
