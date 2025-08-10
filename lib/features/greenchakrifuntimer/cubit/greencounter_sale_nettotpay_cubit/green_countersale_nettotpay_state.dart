abstract class GreenCountersaleNettotpayState {}

class GreenCountersaleNettotpayStateInitial
    extends GreenCountersaleNettotpayState {}

class GreenCountersaleNettotpayStateUpdated
    extends GreenCountersaleNettotpayState {
  // final Map<String, dynamic> data;
  final List<dynamic> data;

  GreenCountersaleNettotpayStateUpdated(this.data);

  @override
  List<Object> get props => [data];
}

class GreenCountersaleNettotpayStateError
    extends GreenCountersaleNettotpayState {
  final String message;
  GreenCountersaleNettotpayStateError(this.message);
}
