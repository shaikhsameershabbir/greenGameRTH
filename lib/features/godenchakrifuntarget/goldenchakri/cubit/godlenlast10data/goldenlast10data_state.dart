abstract class Goldenlast10dataState {}

final class Goldenlast10dataStateInitial extends Goldenlast10dataState {}

final class Goldenlast10dataStateDataLoaded extends Goldenlast10dataState {
  dynamic data;

  Goldenlast10dataStateDataLoaded({required this.data});
}
