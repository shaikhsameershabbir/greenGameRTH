abstract class GetWinAmountState {}

class GetWinAmountInitial extends GetWinAmountState {}

class GetWinAmountLoaded extends GetWinAmountState {
  int winAmount;

  GetWinAmountLoaded(this.winAmount);
  @override
  List<Object> get props => [winAmount];
}

class ClaimTicketLoaded extends GetWinAmountState {}

class ZeroAmountLoaded extends GetWinAmountState {}

class GetWinAmountSocketError extends GetWinAmountState {
  final String errorMessage;
  GetWinAmountSocketError(this.errorMessage);
}
