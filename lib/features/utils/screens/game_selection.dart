import 'dart:io';

import 'package:diamond/features/card12/card12game/cardgamecubits/cubit/card12_last10data_cubit.dart';
import 'package:diamond/features/card12/card12game/cardgamecubits/cubit/card12_last10data_cubit_state.dart';
import 'package:diamond/features/card12/card12game/screen/card12_game_home.dart';
import 'package:diamond/features/card12/wheelstate/card12wheelstate.dart';
import 'package:diamond/features/card16/card16game/cardgamecubits/cubit/card16_last10data_cubit.dart';
import 'package:diamond/features/card16/card16game/screen/card16_game_home.dart';
import 'package:diamond/features/card16/wheelstate/card16wheelstate.dart';
import 'package:diamond/features/daskadam/dus_ka_dam_screen.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/constant/goldenwheel_refresh.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/winnercubit/golden_chakri_winner_cubit.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/golden_home.dart';
import 'package:diamond/features/greenchakrifuntimer/green_home_screen.dart';
import 'package:diamond/features/utils/cubit/allaccountcubit/get_all_account_cubit.dart';
import 'package:diamond/features/utils/cubit/authcubit/auth_cubit.dart';
import 'package:diamond/features/utils/cubit/balance_update_cubit.dart/balance_update_cubit.dart';
import 'package:diamond/features/utils/cubit/balance_update_cubit.dart/balance_update_state.dart';
import 'package:diamond/features/utils/screens/splash_screen.dart';
import 'package:diamond/features/utils/widgets/all_account_dialog.dart';
import 'package:diamond/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

class GameSelection extends StatefulWidget {
  const GameSelection({super.key});

  @override
  State<GameSelection> createState() => _GameSelectionState();
}

class _GameSelectionState extends State<GameSelection> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<BalanceUpdateCubit>().initializeBalanceSocket();
    context.read<GoldenChakriWinnerCubit>().initializeGoldenWinnerSocket();
    context.read<AuthCubit>().getLast10ResultForGoldenChakri();
    context.read<AuthCubit>().getLast10ResultGreen();

    // context.read<AuthCubit>().getLast10ResultCard16();

    context.read<AuthCubit>().getLast10ResultCard16();
    context.read<AuthCubit>().getLast10ResultCard12();
  }

  var data;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    bool is1024768 = size.width <= 1024 && size.height >= 768;
    return Scaffold(
      body: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/login/bg.jpeg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              height: height * 0.09, // Adjust height based on your requirement
              color: Colors.purple, // Background color as per UI
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Left side (Name and Balance)
                  Expanded(
                    child: Row(
                      children: [
                        Text(
                          "Name : $globalusername",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 50),
                        BlocBuilder<BalanceUpdateCubit, BalanceUpdateState>(
                          builder: (context, state) {
                            if (state is BalanceLoaded) {
                              return Text(
                                "Balance: ${state.balance}",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              );
                            }
                            return Text("Balance:");
                          },
                        ),
                      ],
                    ),
                  ),

                  // Right side (Buttons and Icons)
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              String currentDate = DateFormat(
                                'yyyy-MM-dd',
                              ).format(DateTime.now());

                              context
                                  .read<GetAllAccountCubit>()
                                  .getAllAccountData(currentDate, currentDate);

                              showAllAccountPopup(context, width, height);
                            },
                            child: customButton("Account", is1024768),
                          ),
                        ),
                        // Withdraw Details Button
                        const SizedBox(width: 10),

                        Expanded(
                          child: customButton("Withdraw Details", is1024768),
                        ),
                        const SizedBox(width: 10),

                        // Change Password Button
                        Expanded(
                          child: customButton("Change Password", is1024768),
                        ),
                        const SizedBox(width: 10),

                        // Info Icon
                        // GestureDetector(
                        //   onTap: () {
                        //     String currentDate = DateFormat(
                        //       'yyyy-MM-dd',
                        //     ).format(DateTime.now());

                        //     context.read<GetAllAccountCubit>().getAllAccountData(
                        //       currentDate,
                        //       currentDate,
                        //     );

                        //     showAllAccountPopup(context, width, height);
                        //   },
                        //   child: Container(
                        //     width: 40,
                        //     height: 40,
                        //     child: Image.asset(
                        //       "assets/gameselection/info.png",
                        //       fit: BoxFit.contain,
                        //     ),
                        //   ),
                        // ),
                        // const SizedBox(width: 10),

                        // Close Icon
                        GestureDetector(
                          onTap: () {
                            exit(0);
                          },
                          child: Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: const Icon(
                              Icons.close,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: height * 0.08),
            Wrap(
              direction: Axis.horizontal,
              spacing: 5,
              runSpacing:  height * 0.08,
              children: [
              isDkdVisible==0?SizedBox.shrink():  SizedBox(
                  width: MediaQuery.of(context).size.width / 4 - 15,
                  child: GestureDetector(
                    onTap: () {
                      GoldenwheelRefresh.hasGoldenWheelNavigated = false;
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DusKaDamScreen(),
                        ),
                      );
                    },
                    child: Container(
                      height: height * 0.3, // Adjust height as needed
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage("assets/gameselection/dkd.png"),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                ),

            //  isDkdVisible==0?SizedBox.shrink():     SizedBox(width: 10),
            isCard16Visible==0?SizedBox.shrink():      SizedBox(
                  width: MediaQuery.of(context).size.width / 4 - 15,
                  child: BlocListener<
                    Card16Last10dataCubit,
                    Card16Last10DataState
                  >(
                    listener: (context, state) {
                      if (state is Card1610DataLoaded) {
                        data = state.data["data"];
                        String win = data[0]["winner"].toString();
                        Card16wheelstate.outerWheelState = "0$win";
                      }
                    },

                    child: GestureDetector(
                      onTap: () {
                        GoldenwheelRefresh.hasGoldenWheelNavigated = false;
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Card16GameHome(data: data),
                          ),
                        );
                      },
                      child: Container(
                        height: height * 0.3,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                              "assets/gameselection/card16.png",
                            ),
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                // isCard16Visible==0?SizedBox.shrink():         SizedBox(width: 10),
                  isCard12Visible==0?SizedBox.shrink():       SizedBox(
                  width: MediaQuery.of(context).size.width / 4 - 15,
                  child: BlocListener<
                    Card12Last10dataCubit,
                    Card12Last10dataCubitState
                  >(
                    listener: (context, state) {
                      if (state is CCard12Last10dataCubitStateDataLoaded) {
                        data = state.data["data"];
                        String win = data[0]["winner"].toString();
                        WheelState.outerWheelState = "$win$win";
                        // print("@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@ game selection wheel state card 12 ${WheelState.outerWheelState}");
                      }
                    },

                    child: GestureDetector(
                      onTap: () {
                        GoldenwheelRefresh.hasGoldenWheelNavigated = false;

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Card12GameHome(data: data),
                          ),
                        );
                      },
                      child: Container(
                        height: height * 0.3,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                              "assets/gameselection/card12.jpeg",
                            ),
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                  //  isCard12Visible==0?SizedBox.shrink():      SizedBox(width: 10),
                  isGoldenChakriVisible==0?SizedBox.shrink():       SizedBox(
                  width: MediaQuery.of(context).size.width / 4 - 15,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => GoldenHome()),
                      );
                    },
                    child: Container(
                      height: height * 0.3,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(
                            "assets/gameselection/funtarget.png",
                          ),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                ),

             isGreenChakriVisible==0?SizedBox.shrink():     SizedBox(
                  width: MediaQuery.of(context).size.width / 4 - 15,
                  child: GestureDetector(
                    onTap: () {
                      GoldenwheelRefresh.hasGoldenWheelNavigated = false;

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => GreenHomeScreen(),
                        ),
                      );
                    },
                    child: Container(
                      height: height * 0.3, // Adjust height as needed
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(
                            "assets/gameselection/funtimer.png",
                          ),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                ),

              //  isGreenChakriVisible==0?SizedBox.shrink():   SizedBox(width: 10),
                SizedBox(
                  width: MediaQuery.of(context).size.width / 4 - 15,
                  child: Container(
                    height: height * 0.3,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("assets/gameselection/fruit10.png"),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),

                // SizedBox(width: 10),
                SizedBox(
                  width: MediaQuery.of(context).size.width / 4 - 15,
                  child: Container(
                    height: height * 0.3,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("assets/gameselection/fruit12.png"),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),

                // SizedBox(width: 10),
                SizedBox(
                  width: MediaQuery.of(context).size.width / 4 - 15,
                  child: Container(
                    height: height * 0.3,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("assets/gameselection/LOTTRERY.png"),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget customButton(String text, bool is1024768) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Colors.blue, Colors.lightBlueAccent],
        ),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.yellow, width: 2), // Yellow border
      ),
      child: Text(
        textAlign: TextAlign.center,
        text,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.white,
          fontSize: is1024768 ? 12.sp : 13.sp,
        ),
      ),
    );
  }
}
