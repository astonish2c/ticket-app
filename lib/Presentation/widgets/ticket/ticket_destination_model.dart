import 'package:flutter/material.dart';
import 'package:ticket_app/Presentation/widgets/ticket/ticket_flight_model.dart';
import 'package:ticket_app/core/theme/app_text_style.dart';

class TicketDestInfo extends StatelessWidget {
  final String? upTitle;
  final Color upTitleColor;

  final String belowTitle;
  final Color belowTitleColor;

  final CrossAxisAlignment alignment;

  final bool showFlightRoute;

  final Color airplaneColor;
  final Color dashColor;

  const TicketDestInfo({super.key, this.upTitle, required this.belowTitle, this.alignment = CrossAxisAlignment.start, this.showFlightRoute = false, this.airplaneColor = Colors.white, this.upTitleColor = Colors.white, this.belowTitleColor = Colors.white, this.dashColor = Colors.white});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignment,
      children: [
        showFlightRoute
            ? SizedBox(
                height: 24,
                child: TicketFlightWidget(
                  airplaneColor: airplaneColor,
                  dashColor: dashColor,
                ),
              )
            : Text(
                upTitle!,
                style: AppTextStyle.headLineStyle3.copyWith(color: upTitleColor, fontSize: 17),
              ),
        SizedBox(height: 5),
        Text(
          belowTitle,
          style: AppTextStyle.headLineStyle3.copyWith(color: belowTitleColor),
        ),
      ],
    );
  }
}
