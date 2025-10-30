import 'package:flutter/material.dart';
import 'package:ticket_app/Presentation/widgets/ticket/ticket_dash_model.dart';
import 'package:ticket_app/Presentation/widgets/ticket/ticket_destination_model.dart';
import 'package:ticket_app/Presentation/widgets/ticket/ticket_divider_mdoel.dart';

class TicketWidget extends StatelessWidget {
  final Map<String, dynamic> ticket;
  final bool isTicketsScreen;

  const TicketWidget({super.key, required this.ticket, this.isTicketsScreen = false});

  @override
  Widget build(BuildContext context) {
    final deviceWidth = MediaQuery.of(context).size.width;

    return Container(
      width: deviceWidth * (isTicketsScreen ? 1 : 0.80),
      margin: EdgeInsets.only(right: isTicketsScreen ? 0 : 16),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.indigo,
              borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TicketDestInfo(upTitle: '${ticket['from']['code']}', belowTitle: '${ticket['from']['name']}'),
                SizedBox(width: 30),
                Expanded(
                  child: TicketDestInfo(showFlightRoute: true, belowTitle: '${ticket['flying_time']}', alignment: CrossAxisAlignment.center),
                ),
                SizedBox(width: 30),
                TicketDestInfo(upTitle: '${ticket['to']['code']}', belowTitle: '${ticket['to']['name']}', alignment: CrossAxisAlignment.end),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.deepOrange,
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20), bottomRight: Radius.circular(20)),
            ),
            child: Column(
              children: [
                SizedBox(height: 5),
                Row(
                  children: [
                    TicketCutWidget(isLeft: true),
                    Expanded(child: Ticketdashwidget(randomNumber: 18, dashWidth: 10)),
                    TicketCutWidget(isLeft: false),
                  ],
                ),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TicketDestInfo(upTitle: '${ticket['date']}', belowTitle: 'Date'),
                      SizedBox(width: 30),
                      Expanded(
                        child: TicketDestInfo(upTitle: '${ticket['departure_time']}', belowTitle: 'Departure Time', alignment: CrossAxisAlignment.center),
                      ),
                      SizedBox(width: 30),
                      TicketDestInfo(upTitle: '${ticket['number']}', belowTitle: 'Number', alignment: CrossAxisAlignment.end),
                    ],
                  ),
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
