import 'package:flutter/material.dart';
import 'package:ticket_app/Presentation/widgets/ticket/ticket_model.dart';
import 'package:ticket_app/core/routing/route_names.dart';
import 'package:ticket_app/data/dummy_data.dart';

class AllTicketScreen extends StatelessWidget {
  const AllTicketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Widget> tickets = ticketList.map(
      ((ticket) {
        final int index = ticketList.indexOf(ticket);
        return GestureDetector(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: TicketWidget(ticket: ticket, isTicketsScreen: true),
          ),
          onTap: () => Navigator.pushNamed(context, RouteNames.ticketDetailScreen, arguments: {'ticket': ticket, 'index': index}),
        );
      }),
    ).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('All Tickets'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              ...tickets,
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
