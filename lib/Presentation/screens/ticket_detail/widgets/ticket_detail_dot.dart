import 'package:flutter/material.dart';

class TicketBigDot extends StatelessWidget {
  const TicketBigDot({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 25,
      width: 25,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white, width: 2),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black, width: 3),
          color: Colors.red,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white, width: 3),
            color: Colors.black,
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
    );
  }
}
