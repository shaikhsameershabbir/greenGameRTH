abstract class GreenLast10DataState {}

final class GreenLast10dataCubitStateInitial extends GreenLast10DataState {}

final class GreenLast10dataCubitStateDataLoaded extends GreenLast10DataState {
  dynamic data;

  GreenLast10dataCubitStateDataLoaded({required this.data});
}
