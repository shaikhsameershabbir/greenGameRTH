import 'package:diamond/features/greenchakrifuntimer/constants/green_wheel_state.dart';
import 'package:diamond/features/greenchakrifuntimer/cubit/greenlast10data/green_last10_data_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class GreenLast10DataCubit extends Cubit<GreenLast10DataState> {
  final IO.Socket socket;

  GreenLast10DataCubit({required this.socket})
    : super(GreenLast10dataCubitStateInitial());

  void initializeGreenLast10dataSocket(data) {
    final int firstWinner = int.parse(data['data'][0]['winner'].toString());
    // print("gren winnerValue@@@@@@@@@@@@@@@:  $firstWinner");
    GreenWheelState.outerWheelState = "IDEL ${firstWinner}";

    emit(GreenLast10dataCubitStateDataLoaded(data: data));
  }
}
