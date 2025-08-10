abstract class LastTicketDataState {}

class LastTicketDataInitial extends LastTicketDataState {}

class LastTicketDataLoaded extends LastTicketDataState {
  int winAmount;

  LastTicketDataLoaded(this.winAmount);
  @override
  List<Object> get props => [winAmount];
}

class LastTicketDataSocketError extends LastTicketDataState {
  final String errorMessage;
  LastTicketDataSocketError(this.errorMessage);
}
