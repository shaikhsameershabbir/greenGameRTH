abstract class Card16CountersalenettopayState {}

class Card16CountersalenettopayStateInitial
    extends Card16CountersalenettopayState {}

class CCard16CountersalenettopayStateUpdated
    extends Card16CountersalenettopayState {
  // final Map<String, dynamic> data;
  final List<dynamic> data;

  CCard16CountersalenettopayStateUpdated(this.data);

  @override
  List<Object> get props => [data];
}

class CountersaleNettotpayStateError extends Card16CountersalenettopayState {
  final String message;
  CountersaleNettotpayStateError(this.message);
}
