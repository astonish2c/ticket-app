import 'package:flutter/material.dart';

class Ticketdashwidget extends StatelessWidget {
  final int randomNumber;
  final Color dashColor;
  final double dashWidth;

  const Ticketdashwidget({super.key, required this.randomNumber, this.dashColor = Colors.white, this.dashWidth = 4});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        //amount of width available for us in row
        final boxWidth = constraints.constrainWidth();
        //deviding the width by the given number (reducing the width available)
        final dashCount = (boxWidth / randomNumber).floor();
        //placing the items in a row
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //we generate the number of SizedBox for the devided space.
          children: List.generate(
            dashCount,
            (_) => SizedBox(
              width: dashWidth,
              height: 1,
              child: DecoratedBox(decoration: BoxDecoration(color: dashColor)),
            ),
          ),
        );
      },
    );
  }
}
