import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:rive/rive.dart' as rive;

class RiveAnimationStack extends StatefulWidget {
  const RiveAnimationStack({super.key});

  @override
  State<RiveAnimationStack> createState() => _RiveAnimationStackState();
}

class _RiveAnimationStackState extends State<RiveAnimationStack> {
  rive.StateMachineController? controller;
  rive.SMIInput<bool>? spinTrigger;
  int currentState = 0;
  rive.Artboard? _artboard;

  void _onRiveInit(rive.Artboard artboard) {
    _artboard = artboard;
    _loadStateMachine();
  }

  void _loadStateMachine() {
    if (_artboard == null) return;

    // Remove existing controller if any
    if (controller != null) {
      _artboard!.removeController(controller!);
      controller!.dispose();
    }

    // Load new controller
    controller = rive.StateMachineController.fromArtboard(
        _artboard!, currentState.toString());
    if (controller != null) {
      _artboard!.addController(controller!);
      spinTrigger =
          controller!.findInput<bool>('Trigger 1') as rive.SMIInput<bool>;
    }
  }

  void _spinWheel() {
    if (spinTrigger != null) {
      spinTrigger!.value = true;

      // Reset trigger after animation
      Future.delayed(const Duration(milliseconds: 100), () {
        spinTrigger!.value = false;
      });
    }
  }

  void _changeToState1() => setState(() {
        currentState = 1;
        _loadStateMachine();
        _spinWheel();
      });
  void _changeToState2() => setState(() {
        currentState = 2;
        _loadStateMachine();
      });
  void _changeToState3() => setState(() {
        currentState = 3;
        _loadStateMachine();
      });
  void _changeToState4() => setState(() {
        currentState = 4;
        _loadStateMachine();
      });
  void _changeToState5() => setState(() {
        currentState = 5;
        _loadStateMachine();
      });
  void _changeToState6() => setState(() {
        currentState = 6;
        _loadStateMachine();
      });
  void _changeToState7() => setState(() {
        currentState = 7;
        _loadStateMachine();
      });
  void _changeToState8() => setState(() {
        currentState = 8;
        _loadStateMachine();
      });
  void _changeToState9() => setState(() {
        currentState = 9;
        _loadStateMachine();
      });
  void _changeToState10() => setState(() {
        currentState = 10;
        _loadStateMachine();
      });
  void _changeToState11() => setState(() {
        currentState = 11;
        _loadStateMachine();
      });
  void _changeToState12() => setState(() {
        currentState = 12;
        _loadStateMachine();
      });
  void _changeToState13() => setState(() {
        currentState = 13;
        _loadStateMachine();
      });
  void _changeToState14() => setState(() {
        currentState = 14;
        _loadStateMachine();
      });
  void _changeToState15() => setState(() {
        currentState = 15;
        _loadStateMachine();
      });
  void _changeToState16() => setState(() {
        currentState = 16;
        _loadStateMachine();
      });

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  @override
  void initState() {
    // _spinWheel();
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 400,
              height: 400,
              child: rive.RiveAnimation.asset(
                'assets/cardgame/riveanimation/kuber_16.riv',
                fit: BoxFit.contain,
                onInit: _onRiveInit,
              ),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ElevatedButton(
                  onPressed: _changeToState1,
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        currentState == 1 ? Colors.blue : Colors.grey,
                  ),
                  child: const Text('1'),
                ),
                // ElevatedButton(
                //   onPressed: _changeToState2,
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor:
                //         currentState == 2 ? Colors.blue : Colors.grey,
                //   ),
                //   child: const Text('2'),
                // ),
                // ElevatedButton(
                //   onPressed: _changeToState3,
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor:
                //         currentState == 3 ? Colors.blue : Colors.grey,
                //   ),
                //   child: const Text('3'),
                // ),
                // ElevatedButton(
                //   onPressed: _changeToState4,
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor:
                //         currentState == 4 ? Colors.blue : Colors.grey,
                //   ),
                //   child: const Text('4'),
                // ),
                // ElevatedButton(
                //   onPressed: _changeToState5,
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor:
                //         currentState == 5 ? Colors.blue : Colors.grey,
                //   ),
                //   child: const Text('5'),
                // ),
                // ElevatedButton(
                //   onPressed: _changeToState6,
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor:
                //         currentState == 6 ? Colors.blue : Colors.grey,
                //   ),
                //   child: const Text('6'),
                // ),
                // ElevatedButton(
                //   onPressed: _changeToState7,
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor:
                //         currentState == 7 ? Colors.blue : Colors.grey,
                //   ),
                //   child: const Text('7'),
                // ),
                // ElevatedButton(
                //   onPressed: _changeToState8,
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor:
                //         currentState == 8 ? Colors.blue : Colors.grey,
                //   ),
                //   child: const Text('8'),
                // ),
                // ElevatedButton(
                //   onPressed: _changeToState9,
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor:
                //         currentState == 9 ? Colors.blue : Colors.grey,
                //   ),
                //   child: const Text('9'),
                // ),
                // ElevatedButton(
                //   onPressed: _changeToState10,
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor:
                //         currentState == 10 ? Colors.blue : Colors.grey,
                //   ),
                //   child: const Text('10'),
                // ),
                // ElevatedButton(
                //   onPressed: _changeToState11,
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor:
                //         currentState == 11 ? Colors.blue : Colors.grey,
                //   ),
                //   child: const Text('11'),
                // ),
                // ElevatedButton(
                //   onPressed: _changeToState12,
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor:
                //         currentState == 12 ? Colors.blue : Colors.grey,
                //   ),
                //   child: const Text('12'),
                // ),
                // ElevatedButton(
                //   onPressed: _changeToState13,
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor:
                //         currentState == 13 ? Colors.blue : Colors.grey,
                //   ),
                //   child: const Text('13'),
                // ),
                // ElevatedButton(
                //   onPressed: _changeToState14,
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor:
                //         currentState == 14 ? Colors.blue : Colors.grey,
                //   ),
                //   child: const Text('14'),
                // ),
                // ElevatedButton(
                //   onPressed: _changeToState15,
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor:
                //         currentState == 15 ? Colors.blue : Colors.grey,
                //   ),
                //   child: const Text('15'),
                // ),
                // ElevatedButton(
                //   onPressed: _changeToState16,
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor:
                //         currentState == 16 ? Colors.blue : Colors.grey,
                //   ),
                //   child: const Text('16'),
                // ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _spinWheel,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 20,
                ),
              ),
              child: const Text(
                'SPIN',
                style: TextStyle(fontSize: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// class Card16GameHome extends StatefulWidget {
//   const Card16GameHome({super.key});

//   @override
//   State<Card16GameHome> createState() => _WheelSpinnerScreenState();
// }

// class _WheelSpinnerScreenState extends State<Card16GameHome> {
//   rive.StateMachineController? controller;
//   rive.SMIInput<bool>? spinTrigger;
//   int currentState = 0;
//   rive.Artboard? _artboard;

//   void _onRiveInit(rive.Artboard artboard) {
//     _artboard = artboard;
//     _loadStateMachine();
//   }

//   void _loadStateMachine() {
//     if (_artboard == null) return;

//     // Remove existing controller if any
//     if (controller != null) {
//       _artboard!.removeController(controller!);
//       controller!.dispose();
//     }

//     // Load new controller
//     controller = rive.StateMachineController.fromArtboard(
//         _artboard!, currentState.toString());
//     if (controller != null) {
//       _artboard!.addController(controller!);
//       spinTrigger =
//           controller!.findInput<bool>('Trigger 1') as rive.SMIInput<bool>;
//     }
//   }

//   void _spinWheel() {
//     if (spinTrigger != null) {
//       spinTrigger!.value = true;

//       // Reset trigger after animation
//       Future.delayed(const Duration(milliseconds: 100), () {
//         spinTrigger!.value = false;
//       });
//     }
//   }

//   void _changeToState1() => setState(() {
//         currentState = 1;
//         _loadStateMachine();
//         _spinWheel();
//       });
//   void _changeToState2() => setState(() {
//         currentState = 2;
//         _loadStateMachine();
//       });
//   void _changeToState3() => setState(() {
//         currentState = 3;
//         _loadStateMachine();
//       });
//   void _changeToState4() => setState(() {
//         currentState = 4;
//         _loadStateMachine();
//       });
//   void _changeToState5() => setState(() {
//         currentState = 5;
//         _loadStateMachine();
//       });
//   void _changeToState6() => setState(() {
//         currentState = 6;
//         _loadStateMachine();
//       });
//   void _changeToState7() => setState(() {
//         currentState = 7;
//         _loadStateMachine();
//       });
//   void _changeToState8() => setState(() {
//         currentState = 8;
//         _loadStateMachine();
//       });
//   void _changeToState9() => setState(() {
//         currentState = 9;
//         _loadStateMachine();
//       });
//   void _changeToState10() => setState(() {
//         currentState = 10;
//         _loadStateMachine();
//       });
//   void _changeToState11() => setState(() {
//         currentState = 11;
//         _loadStateMachine();
//       });
//   void _changeToState12() => setState(() {
//         currentState = 12;
//         _loadStateMachine();
//       });
//   void _changeToState13() => setState(() {
//         currentState = 13;
//         _loadStateMachine();
//       });
//   void _changeToState14() => setState(() {
//         currentState = 14;
//         _loadStateMachine();
//       });
//   void _changeToState15() => setState(() {
//         currentState = 15;
//         _loadStateMachine();
//       });
//   void _changeToState16() => setState(() {
//         currentState = 16;
//         _loadStateMachine();
//       });

//   @override
//   void dispose() {
//     controller?.dispose();
//     super.dispose();
//   }

//   @override
//   void initState() {
//     // _spinWheel();
//     // TODO: implement initState
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             SizedBox(
//               width: 400,
//               height: 400,
//               child: rive.RiveAnimation.asset(
//                 'assets/cardgame/riveanimation/kuber_16.riv',
//                 fit: BoxFit.contain,
//                 onInit: _onRiveInit,
//               ),
//             ),
//             const SizedBox(height: 20),
//             Wrap(
//               spacing: 8,
//               runSpacing: 8,
//               children: [
//                 ElevatedButton(
//                   onPressed: _changeToState1,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor:
//                         currentState == 1 ? Colors.blue : Colors.grey,
//                   ),
//                   child: const Text('1'),
//                 ),
//                 // ElevatedButton(
//                 //   onPressed: _changeToState2,
//                 //   style: ElevatedButton.styleFrom(
//                 //     backgroundColor:
//                 //         currentState == 2 ? Colors.blue : Colors.grey,
//                 //   ),
//                 //   child: const Text('2'),
//                 // ),
//                 // ElevatedButton(
//                 //   onPressed: _changeToState3,
//                 //   style: ElevatedButton.styleFrom(
//                 //     backgroundColor:
//                 //         currentState == 3 ? Colors.blue : Colors.grey,
//                 //   ),
//                 //   child: const Text('3'),
//                 // ),
//                 // ElevatedButton(
//                 //   onPressed: _changeToState4,
//                 //   style: ElevatedButton.styleFrom(
//                 //     backgroundColor:
//                 //         currentState == 4 ? Colors.blue : Colors.grey,
//                 //   ),
//                 //   child: const Text('4'),
//                 // ),
//                 // ElevatedButton(
//                 //   onPressed: _changeToState5,
//                 //   style: ElevatedButton.styleFrom(
//                 //     backgroundColor:
//                 //         currentState == 5 ? Colors.blue : Colors.grey,
//                 //   ),
//                 //   child: const Text('5'),
//                 // ),
//                 // ElevatedButton(
//                 //   onPressed: _changeToState6,
//                 //   style: ElevatedButton.styleFrom(
//                 //     backgroundColor:
//                 //         currentState == 6 ? Colors.blue : Colors.grey,
//                 //   ),
//                 //   child: const Text('6'),
//                 // ),
//                 // ElevatedButton(
//                 //   onPressed: _changeToState7,
//                 //   style: ElevatedButton.styleFrom(
//                 //     backgroundColor:
//                 //         currentState == 7 ? Colors.blue : Colors.grey,
//                 //   ),
//                 //   child: const Text('7'),
//                 // ),
//                 // ElevatedButton(
//                 //   onPressed: _changeToState8,
//                 //   style: ElevatedButton.styleFrom(
//                 //     backgroundColor:
//                 //         currentState == 8 ? Colors.blue : Colors.grey,
//                 //   ),
//                 //   child: const Text('8'),
//                 // ),
//                 // ElevatedButton(
//                 //   onPressed: _changeToState9,
//                 //   style: ElevatedButton.styleFrom(
//                 //     backgroundColor:
//                 //         currentState == 9 ? Colors.blue : Colors.grey,
//                 //   ),
//                 //   child: const Text('9'),
//                 // ),
//                 // ElevatedButton(
//                 //   onPressed: _changeToState10,
//                 //   style: ElevatedButton.styleFrom(
//                 //     backgroundColor:
//                 //         currentState == 10 ? Colors.blue : Colors.grey,
//                 //   ),
//                 //   child: const Text('10'),
//                 // ),
//                 // ElevatedButton(
//                 //   onPressed: _changeToState11,
//                 //   style: ElevatedButton.styleFrom(
//                 //     backgroundColor:
//                 //         currentState == 11 ? Colors.blue : Colors.grey,
//                 //   ),
//                 //   child: const Text('11'),
//                 // ),
//                 // ElevatedButton(
//                 //   onPressed: _changeToState12,
//                 //   style: ElevatedButton.styleFrom(
//                 //     backgroundColor:
//                 //         currentState == 12 ? Colors.blue : Colors.grey,
//                 //   ),
//                 //   child: const Text('12'),
//                 // ),
//                 // ElevatedButton(
//                 //   onPressed: _changeToState13,
//                 //   style: ElevatedButton.styleFrom(
//                 //     backgroundColor:
//                 //         currentState == 13 ? Colors.blue : Colors.grey,
//                 //   ),
//                 //   child: const Text('13'),
//                 // ),
//                 // ElevatedButton(
//                 //   onPressed: _changeToState14,
//                 //   style: ElevatedButton.styleFrom(
//                 //     backgroundColor:
//                 //         currentState == 14 ? Colors.blue : Colors.grey,
//                 //   ),
//                 //   child: const Text('14'),
//                 // ),
//                 // ElevatedButton(
//                 //   onPressed: _changeToState15,
//                 //   style: ElevatedButton.styleFrom(
//                 //     backgroundColor:
//                 //         currentState == 15 ? Colors.blue : Colors.grey,
//                 //   ),
//                 //   child: const Text('15'),
//                 // ),
//                 // ElevatedButton(
//                 //   onPressed: _changeToState16,
//                 //   style: ElevatedButton.styleFrom(
//                 //     backgroundColor:
//                 //         currentState == 16 ? Colors.blue : Colors.grey,
//                 //   ),
//                 //   child: const Text('16'),
//                 // ),
//               ],
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: _spinWheel,
//               style: ElevatedButton.styleFrom(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 40,
//                   vertical: 20,
//                 ),
//               ),
//               child: const Text(
//                 'SPIN',
//                 style: TextStyle(fontSize: 20),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
