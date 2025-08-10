import 'package:diamond/features/greenchakrifuntimer/cubit/claimticket/winamounthomepage/green_chakri_win_amount_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:socket_io_client/socket_io_client.dart' as IO;

class GreenChakriWinAmountCubit extends Cubit<GreenChakriWinAmountState> {
  final IO.Socket socket;

  GreenChakriWinAmountCubit({required this.socket})
    : super(GreenChakriWinAmountStateInitial());

  Future<void> initializeWinAmountSocket(String amount) async {
    print(
      "===========Before win amount inside main cubit with ${amount}=========================",
    );
    emit(GreenChakriWinAmountStateLoaded(amount));
    Future.delayed(Duration(seconds: 20), () {
      resetWinAmount();
    });
  }

  Future<void> resetWinAmount() async {
    emit(GreenChakriResetWinAmountLoaded("0"));
  }
}
