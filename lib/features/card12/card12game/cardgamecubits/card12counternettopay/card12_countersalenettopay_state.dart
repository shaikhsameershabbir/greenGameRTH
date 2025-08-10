abstract class Card12CountersalenettopayState {}

class Card12CountersalenettopayStateInitial
    extends Card12CountersalenettopayState {}

class CCard12CountersalenettopayStateUpdated
    extends Card12CountersalenettopayState {
  // final Map<String, dynamic> data;
  final List<dynamic> data;

  CCard12CountersalenettopayStateUpdated(this.data);

  @override
  List<Object> get props => [data];
}

class CountersaleNettotpayStateError extends Card12CountersalenettopayState {
  final String message;
  CountersaleNettotpayStateError(this.message);
}
