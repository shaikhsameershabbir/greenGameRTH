part of 'card16_last10data_cubit.dart';

@immutable
sealed class Card16Last10DataState {}

final class Card16UsernameCubitInitial extends Card16Last10DataState {}

final class Card1610DataLoaded extends Card16Last10DataState {
  dynamic data;

  Card1610DataLoaded({required this.data});
}
