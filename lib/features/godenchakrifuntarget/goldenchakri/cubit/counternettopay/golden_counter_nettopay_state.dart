abstract class GoldenCountersaleNettotpayState {}

class GoldenCountersaleNettotpayStateInitial
    extends GoldenCountersaleNettotpayState {}

class GoldenCountersaleNettotpayStateUpdated
    extends GoldenCountersaleNettotpayState {
  // final Map<String, dynamic> data;
  final List<dynamic> data;

  GoldenCountersaleNettotpayStateUpdated(this.data);

  @override
  List<Object> get props => [data];
}

class GoldenCountersaleNettotpayStateError
    extends GoldenCountersaleNettotpayState {
  final String message;
  GoldenCountersaleNettotpayStateError(this.message);
}
