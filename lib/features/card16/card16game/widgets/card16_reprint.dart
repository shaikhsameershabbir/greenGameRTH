import 'package:diamond/features/card16/card16game/widgets/card16_custom_button.dart';
import 'package:diamond/features/utils/cubit/authcubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

void card16reprintDialog(
  BuildContext context,
  double width,
  double height,
  last10betData,
  int gameid,
  String gameName
) {
  // print("============== hello in reprint dialog 1");
  showDialog(
    context: context,
    builder: (BuildContext context) {
      double widthh = MediaQuery.of(context).size.width;
      double heightt = MediaQuery.of(context).size.height;
      return Dialog(
        child: Container(
          width: widthh * 0.70, // Set the desired width
          height: heightt * 0.72, // Set the desired height
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/bg.png"),
              fit: BoxFit.cover,
            ),
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header Section
              Container(
                width: width * 0.9,
                height: height * 0.05,
                color: Colors.white,
                child: Row(
                  children: [
                    // SizedBox(width: 60, height: 60),
                    // Spacer(),
                    Text(
                      "REPRINT",
                      style: TextStyle(
                        fontSize: 15.sp,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    // Spacer(),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pop(); // Close the dialog
                      },
                      child: Image.asset(
                        "assets/green_game/cross.png",
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              ReprintMenuTable(last10BetData: last10betData,gameId:gameid),
            ],
          ),
        ),
      );
    },
  );
}

class ReprintMenuTable extends StatefulWidget {
  final List<Map<String, dynamic>> last10BetData;
  final int gameId;
  const ReprintMenuTable({super.key, required this.last10BetData, required this.gameId});

  @override
  State<ReprintMenuTable> createState() => _ReprintMenuTableState();
}

class _ReprintMenuTableState extends State<ReprintMenuTable> {
  List<Map<String, dynamic>> data = [];

  String formatDate(String dateStr) {
    DateTime dateTime = DateTime.parse(dateStr);
    return DateFormat("dd-MM-yyyy").format(dateTime);
  }

  updatedData() {
    setState(() {
      data = widget.last10BetData;
    });
  }

  @override
  void initState() {
    // print("============== hello in reprint dialog 2");

    // TODO: implement initState
    updatedData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // print("============== hello in reprint dialog 3");

    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    bool isSmallScreen = screenWidth <= 1024 && screenHeight >= 768;
    bool is360x640 = screenWidth <= 640 && screenHeight >= 336;

    return is360x640
        ? Container(
          width: screenWidth,
          color: Colors.white,
          child: SingleChildScrollView(
            child: Table(
              border: TableBorder.all(color: Colors.grey, width: 0.5),
              columnWidths: {
                0: FlexColumnWidth(0.5), // Sr.No
                1: FlexColumnWidth(1.2), // Ticket Id
                2: FlexColumnWidth(1.2), // Draw Date
                3: FlexColumnWidth(1.2), // Draw Time
                4: FlexColumnWidth(1.0), // Total Points
                5: FlexColumnWidth(1.2), // Action
              },
              children: [
                // Header Row
                TableRow(
                  decoration: BoxDecoration(
                    color: Colors.white, // Light blue color
                  ),
                  children: [
                    TableCell(child: _buildHeaderCell640360('Sr.No')),
                    TableCell(child: _buildHeaderCell640360('Ticket Id')),
                    TableCell(child: _buildHeaderCell640360('Draw Date')),
                    TableCell(child: _buildHeaderCell640360('Draw Time')),
                    TableCell(child: _buildHeaderCell640360('Total Points')),
                    TableCell(child: _buildHeaderCell640360('Action')),
                  ],
                ),
                // Data Row
                ...List.generate(data.length, (index) {
                  // print("============== hello in reprint dialog 4");

                  var item = data[index];
                  // print("items  =  $item");
                  return TableRow(
                    decoration: BoxDecoration(color: Colors.white),
                    children: [
                      // TableCell(child: _buildDataCell('30')),
                      _buildDataCell640360(
                        (index + 1).toString(),
                      ), // Serial Number
                      _buildDataCell640360(
                        item['ticketId'].toString(),
                      ), // Ticket ID
                      _buildDataCell640360(
                        formatDate(item['drawDate']),
                      ), // Draw Date
                      _buildDataCell640360(item['drawTime']), // Draw Time
                      _buildDataCell640360(
                        item['betTotal'].toString(),
                      ), // Bet Total
                      TableCell(
                        child: Container(
                          // padding: EdgeInsets.all(8),
                          child: Card16CustomButton(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.bold,
                            backgroundColor: Color.fromARGB(255, 156, 151, 2),
                            buttonText: "REPRINT",
                            onPressed: () {
                              print(
                                "print ticket on click ${item['ticketId']}",
                              );
                              if (widget.gameId == 2) {
                                context
                                  .read<AuthCubit>()
                                  .getSingleTicketDataCard16(
                                    item['ticketId'].toString(),
                                    2,
                                    "Reprint"
                                  );
                                
                              }else{
                                  context
                                  .read<AuthCubit>()
                                  .getSingleTicketDataCard16(
                                    item['ticketId'].toString(),
                                    3,
                                    "Reprint"
                                  );
                              }
                            },
                            btnwidth: screenWidth * 0.15,
                            btnheight: screenHeight * 0.1,
                            borderRadius: 0,
                          ),
                        ),
                      ),
                    ],
                  );
                }),
              ],
            ),
          ),
        )
        : Container(
          width: isSmallScreen ? screenWidth * 0.75 : screenWidth * 0.6,
          // height: 500,
          color: Colors.white,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  width: screenWidth * 0.9,
                  height: screenHeight * 0.05,
                  color: Colors.white,
                  child: Row(
                    children: [
                      // SizedBox(width: 60, height: 60),
                      Text(""),
                      Spacer(),
                      Text(
                        "REPRINT",
                        style: TextStyle(
                          fontSize: 15.sp,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Spacer(),
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context).pop(); // Close the dialog
                        },
                        child: Image.asset(
                          "assets/green_game/cross.png",
                          // color: Colors.red,
                        ),
                      ),
                    ],
                  ),
                ),
                Table(
                  border: TableBorder.all(color: Colors.grey, width: 0.5),
                  columnWidths: {
                    0: FlexColumnWidth(0.5), // Sr.No
                    1: FlexColumnWidth(1.2), // Ticket Id
                    2: FlexColumnWidth(1.2), // Draw Date
                    3: FlexColumnWidth(1.2), // Draw Time
                    4: FlexColumnWidth(1.0), // Total Points
                    5: FlexColumnWidth(0.8), // Action
                  },
                  children: [
                    // Header Row
                    TableRow(
                      decoration: BoxDecoration(
                        color: Color(0xFF00b700), // Light blue color
                      ),
                      children: [
                        TableCell(child: _buildHeaderCell('Sr.No')),
                        TableCell(child: _buildHeaderCell('Ticket Id')),
                        TableCell(child: _buildHeaderCell('Draw Date')),
                        TableCell(child: _buildHeaderCell('Draw Time')),
                        TableCell(child: _buildHeaderCell('Total Points')),
                        TableCell(child: _buildHeaderCell('Action')),
                      ],
                    ),
                    // Data Row
                    ...List.generate(data.length, (index) {
                      // print("============== hello in reprint dialog 4");

                      var item = data[index];
                      // print("items  =  $item");
                      return TableRow(
                        decoration: BoxDecoration(color: Colors.white),
                        children: [
                          // TableCell(child: _buildDataCell('30')),
                          _buildDataCell(
                            (index + 1).toString(),
                          ), // Serial Number
                          _buildDataCell(
                            item['ticketId'].toString(),
                          ), // Ticket ID
                          _buildDataCell(
                            formatDate(item['drawDate']),
                          ), // Draw Date
                          _buildDataCell(item['drawTime']), // Draw Time
                          _buildDataCell(
                            item['betTotal'].toString(),
                          ), // Bet Total
                          TableCell(
                            child: Container(
                              // padding: EdgeInsets.all(8),
                              child: Card16CustomButton(
                                fontSize: 11.sp,
                                fontWeight: FontWeight.bold,
                                backgroundColor: Color.fromARGB(
                                  255,
                                  156,
                                  151,
                                  2,
                                ),
                                buttonText: "REPRINT",
                                onPressed: () {
                                  // print("print ticket on click ${item['ticketId']}");
                                 if (widget.gameId == 2) {
                                context
                                  .read<AuthCubit>()
                                  .getSingleTicketDataCard16(
                                    item['ticketId'].toString(),
                                    2,
                                    "Reprint"
                                  );
                                
                              }else{
                                  context
                                  .read<AuthCubit>()
                                  .getSingleTicketDataCard16(
                                    item['ticketId'].toString(),
                                    3,
                                    "Reprint"
                                  );
                              }
                                },
                                btnwidth: screenWidth * 0.07,
                                btnheight: screenHeight * 0.05,
                                borderRadius: 0,
                              ),
                            ),
                          ),
                        ],
                      );
                    }),
                  ],
                ),
              ],
            ),
          ),
        );
  }

  Widget _buildHeaderCell640360(String text) {
    return Container(
      padding: EdgeInsets.all(3),
      child: Text(
        text,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 14.sp,
          color: Colors.white,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildHeaderCell(String text) {
    return Container(
      padding: EdgeInsets.all(8),
      child: Text(
        text,
        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildDataCell640360(String text) {
    return Container(
      padding: EdgeInsets.all(8),
      child: SelectableText(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 14.sp, color: Colors.white),
      ),
    );
  }

  Widget _buildDataCell(String text) {
    return Container(
      padding: EdgeInsets.all(8),
      child: SelectableText(text, textAlign: TextAlign.center),
    );
  }
}
