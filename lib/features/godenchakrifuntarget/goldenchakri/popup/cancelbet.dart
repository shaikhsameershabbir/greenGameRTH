import 'package:diamond/features/godenchakrifuntarget/goldenchakri/constant/custom_button.dart';
import 'package:diamond/features/utils/cubit/authcubit/auth_cubit.dart';
import 'package:diamond/features/utils/cubit/balance_update_cubit.dart/balance_update_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:intl/intl.dart';

import 'package:sizer/sizer.dart';

void cancelDialog(context, width, height, Function onDialogClosed) {
  // print("inside dialog box");

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      // context.read<BalanceUpdateCubit>().initializeBalanceSocket();
      return Dialog(
        child: Container(
          width: width * 0.70, // Set the desired width
          height: height * 0.52, // Set the desired height
          color: Colors.white,

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header Section
              Container(
                width: width * 0.9,
                height: height * 0.05,
                color: Colors.teal,
                child: Row(
                  children: [
                    SizedBox(width: 60, height: 60),
                    Spacer(),
                    Text(
                      "CANCEL",
                      style: TextStyle(
                        fontSize: 15.sp,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context); // Close the dialog
                        onDialogClosed(context);
                      },
                      child: Image.asset("assets/duskadam/closewindow.png"),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              CancelMenuTable(),
            ],
          ),
        ),
      );
    },
  );
}

class CancelMenuTable extends StatefulWidget {
  const CancelMenuTable({super.key});

  @override
  State<CancelMenuTable> createState() => _CancelMenuTableState();
}

class _CancelMenuTableState extends State<CancelMenuTable> {
  String formatDate(String dateStr) {
    DateTime dateTime = DateTime.parse(dateStr);
    return DateFormat("dd-MM-yyyy").format(dateTime);
  }

  @override
  Widget build(BuildContext context) {
    // print("Building CancelMenuTable UI");

    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        List<Map<String, dynamic>> tickets = [];
        // print("print state 1 ");
        // print(state);

        if (state is AuthCurrentDrawTicketsLoaded) {
          tickets = state.tickets;
        }

        return Container(
          width: screenWidth * 0.6,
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
                5: FlexColumnWidth(0.8), // Action
              },
              children: [
                // Header Row
                TableRow(
                  decoration: BoxDecoration(
                    color: Colors.teal, // Light blue color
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
                if (tickets.isNotEmpty)
                  ...List.generate(tickets.length, (index) {
                    var ticket = tickets[index];
                    return TableRow(
                      decoration: BoxDecoration(color: Colors.white),
                      children: [
                        _buildDataCell((index + 1).toString()), // Serial Number
                        _buildDataCell(
                          ticket['ticketId'].toString(),
                        ), // Ticket ID
                        _buildDataCell(
                          formatDate(ticket['drawDate']),
                        ), // Draw Date
                        _buildDataCell(ticket['drawTime']), // Draw Time
                        _buildDataCell(
                          ticket['betTotal'].toString(),
                        ), // Bet Total
                        TableCell(
                          child: Container(
                            child: GoldenChakriCustomButton(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.bold,
                              backgroundColor: Color.fromARGB(255, 156, 151, 2),
                              buttonText: "CANCEL",
                              onPressed: () {
                                try {
                                  context.read<AuthCubit>().sendCancelTicket(
                                    ticket['ticketId'].toString(),
                                    context,
                                    3,
                                  );
                                  context
                                      .read<BalanceUpdateCubit>()
                                      .initializeBalanceSocket();
                                  // showSuccessDialog(
                                  //     context,
                                  //     "Ticket successfully cancelled and balance updated",
                                  //     "",
                                  //     0,
                                  //     '10 Ka Dum');
                                } catch (e) {
                                  // print("error occured while canceling ticket");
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
                  })
                else
                  TableRow(
                    decoration: BoxDecoration(
                      color: Colors.white, // Light blue color
                    ),
                    children: [
                      TableCell(child: _buildHeaderCell('')),
                      TableCell(child: _buildHeaderCell('')),
                      TableCell(child: _buildHeaderCell('')),
                      TableCell(child: _buildHeaderCell('')),
                      TableCell(child: _buildHeaderCell('')),
                      TableCell(child: _buildHeaderCell('')),
                    ],
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  // "Ticket successfully cancelled and balance updated"

  Widget _buildHeaderCell(String text) {
    return Container(
      padding: EdgeInsets.all(8),
      child: Text(
        text,
        style: TextStyle(fontWeight: FontWeight.bold),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildDataCell(String text) {
    return Container(
      padding: EdgeInsets.all(8),
      child: Text(text, textAlign: TextAlign.center),
    );
  }
}
