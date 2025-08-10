abstract class GetAllAccountState {}

class GetAllAccountStateInitial extends GetAllAccountState {}

class GetAllAccountStateUpdated extends GetAllAccountState {
  // final Map<String, dynamic> data;
  final List<dynamic> data;

  GetAllAccountStateUpdated(this.data);

  @override
  List<Object> get props => [data];
}

class CountersaleNettotpayStateError extends GetAllAccountState {
  final String message;
  CountersaleNettotpayStateError(this.message);
}
