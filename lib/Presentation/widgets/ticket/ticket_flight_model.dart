import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:ticket_app/Presentation/widgets/ticket/ticket_dash_model.dart';

class TicketFlightWidget extends StatelessWidget {
  final Color airplaneColor;
  final Color dashColor;

  const TicketFlightWidget({super.key, this.airplaneColor = Colors.white, this.dashColor = Colors.white});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 15,
          width: 15,
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            border: Border.all(color: airplaneColor, width: 3),
            borderRadius: BorderRadius.circular(20),
            // color: Colors.white,
          ),
        ),
        Expanded(
          child: Stack(
            children: [
              SizedBox(height: 24, child: Ticketdashwidget(randomNumber: 7, dashColor: dashColor)),
              Center(
                child: Transform.rotate(angle: 0, child: Icon(FluentIcons.airplane_16_filled, color: airplaneColor)),
              ),
            ],
          ),
        ),
        Container(
          height: 15,
          width: 15,
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            border: Border.all(color: airplaneColor, width: 3),
            borderRadius: BorderRadius.circular(20),
            // color: Colors.white,
          ),
        ),
      ],
    );
  }
}
