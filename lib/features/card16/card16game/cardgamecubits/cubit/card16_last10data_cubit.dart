import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

part 'card16_last10data_cubit_state.dart';

var card16oneTimeLast10data = [];

class Card16Last10dataCubit extends Cubit<Card16Last10DataState> {
  final IO.Socket socket;

  Card16Last10dataCubit({required this.socket})
    : super(Card16UsernameCubitInitial());

  void initializeCard16Last10dataSocket(data) {
    card16oneTimeLast10data = data['data'];
    // print("last 10 card 16   $data");
    emit(Card1610DataLoaded(data: data));
  }
}
