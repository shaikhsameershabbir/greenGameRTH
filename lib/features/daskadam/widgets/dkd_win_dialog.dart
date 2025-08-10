import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
class DkdWinDialog extends StatelessWidget {
  final Map<String, dynamic> winData;

  const DkdWinDialog({Key? key, required this.winData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool success = winData["success"] ?? false;
    bool already = winData["already"] ?? false;

    Map<String, dynamic> data = winData["data"] ?? {};

    String message = data["message"] ?? winData["message"] ?? "No message available";
    int betTotal = data["betTotal"] ?? 0;
    int gameId = data["gameId"] ?? 0;
    int winAmount = data["winAmount"] ?? 0;
    var claimTime = data["claimTime"] ?? "";
    int winner = data["winner"] ?? 0;
    String drawTime = data["drawTime"] ?? "";
    int claimStatus = data["claimStatus"] ?? 0;
    String claimDate = data["claimDate"] ?? "";
    String drawDate = data["drawDate"] ?? "";
    int xValue = data["xValue"] ?? 0;
    int userId = data["userId"] ?? 0;

    Future.delayed(const Duration(seconds: 5), () {
      if (Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    });

    return AlertDialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      content: Stack(
        alignment: Alignment.topCenter,
        children: [
          Image.asset(
            "assets/successdialog.png",
            fit: BoxFit.contain,
            width: MediaQuery.of(context).size.width * 0.4,
            height: MediaQuery.of(context).size.height * 0.5,
          ),
          Positioned(child: Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: Colors.red,
              shape: BoxShape.circle,
              
            ),
            child: Icon(Icons.close,color: Colors.white,),
          )),
          Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                message,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: const Color(0xFF080808),
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              (success == false && already == false)
                  ? const SizedBox.shrink()
                  : Stack(
                      alignment: Alignment.center,
                      children: [
                        Image.asset(
                          "assets/3X.png",
                          fit: BoxFit.contain,
                          width: MediaQuery.of(context).size.width * 0.15,
                          height: MediaQuery.of(context).size.height * 0.07,
                        ),
                        Text(
                          "${xValue}X",
                          style: TextStyle(
                            fontSize: 20.sp,
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
              const SizedBox(height: 10),
              Image.asset(
                "assets/TOTALWIN.png",
                fit: BoxFit.contain,
                width: MediaQuery.of(context).size.width * 0.15,
                height: MediaQuery.of(context).size.height * 0.07,
              ),
              const SizedBox(height: 5),
              Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    "assets/Rectanglebg.png",
                    fit: BoxFit.contain,
                    width: MediaQuery.of(context).size.width * 0.15,
                    height: MediaQuery.of(context).size.height * 0.07,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "$winAmount",
                    style: TextStyle(
                      fontSize: 20.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              (success == false && already == true)
                  ? Text(
                      "Claim Date And Time - $claimDate $claimTime",
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  : const SizedBox.shrink(),
            ],
          ),
        ],
      ),
    );
  }
}
