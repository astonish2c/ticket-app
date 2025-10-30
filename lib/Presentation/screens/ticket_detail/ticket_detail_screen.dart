import 'package:flutter/material.dart';
import 'package:ticket_app/Presentation/screens/search/widgets/search_category_switch.dart';
import 'package:ticket_app/Presentation/screens/ticket_detail/widgets/ticket_detail_dot.dart';
import 'package:ticket_app/Presentation/screens/ticket_detail/widgets/ticket_detail_row.dart';
import 'package:ticket_app/Presentation/widgets/ticket/ticket_dash_model.dart';
import 'package:ticket_app/Presentation/widgets/ticket/ticket_destination_model.dart';
import 'package:ticket_app/Presentation/widgets/ticket/ticket_model.dart';
import 'package:ticket_app/core/constants/app_strings.dart';
import 'package:ticket_app/core/theme/app_text_style.dart';
import 'package:ticket_app/data/dummy_data.dart';

class TicketDetailScreen extends StatefulWidget {
  const TicketDetailScreen({super.key});

  @override
  State<TicketDetailScreen> createState() => _TicketDetailScreenState();
}

class _TicketDetailScreenState extends State<TicketDetailScreen> {
  late int ticketIndex;
  late Map<String, dynamic>? ticket;

  @override
  void didChangeDependencies() {
    final args = ModalRoute.of(context)!.settings.arguments;
    if (args == null) {
      ticket = ticketList[0];
      ticketIndex = 0;
    } else {
      final Map<String, dynamic> arguments = args as Map<String, dynamic>;
      ticket = arguments['ticket'];
      ticketIndex = arguments['index'] as int;
    }

    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    final fromCode = ticket!['from']['code'];
    final fromName = ticket!['from']['name'];
    final toName = ticket!['to']['name'];
    final toCode = ticket!['to']['code'];
    final flyingTime = ticket!['flying_time'];
    final date = ticket!['date'];
    final departureTime = ticket!['departure_time'];
    final number = ticket!['number'];
    final passengerName = 'Flutter Dash';
    final passengerNumber = '5221 478566';
    final eTicketNumber = '0055 444 77145';
    final bookingCode = 'B2SG28';
    final visaCardNumber = '*** 2462';
    final price = '\$249.99';

    return Scaffold(
      extendBodyBehindAppBar: false,
      appBar: AppBar(
        toolbarHeight: 80, // total height of AppBar
        titleSpacing: 20, // optional horizontal spacing
        title: Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Text(
            'Tickets',
            style: AppTextStyle.headLineStyle1.copyWith(fontSize: 32),
          ),
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // SizedBox(height: 70),
              // Text('Tickets', style: AppTextStyle.headLineStyle1.copyWith(fontSize: 32)),
              // SizedBox(height: 20),
              Row(
                children: [
                  Expanded(child: SearchCategorySwitch(title: 'Upcoming', isLeft: true, isSelected: true)),
                  Expanded(child: SearchCategorySwitch(title: 'Previous')),
                ],
              ),
              SizedBox(height: 20),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade300,
                      blurRadius: 1,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          Expanded(
                            child: TicketDestInfo(belowTitle: fromCode, upTitle: fromName, upTitleColor: Colors.black, belowTitleColor: Colors.grey),
                          ),
                          Expanded(
                            child: TicketDestInfo(belowTitle: flyingTime, belowTitleColor: Colors.black, showFlightRoute: true, alignment: CrossAxisAlignment.center, airplaneColor: Colors.blue, dashColor: Colors.grey),
                          ),
                          Expanded(
                            child: TicketDestInfo(belowTitle: toName, upTitle: toCode, upTitleColor: Colors.black, belowTitleColor: Colors.grey, alignment: CrossAxisAlignment.end),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 30),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          Expanded(
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Ticketdashwidget(randomNumber: 20, dashColor: Colors.grey.shade400, dashWidth: 7),
                                Positioned(
                                  top: -13,
                                  left: -30,
                                  child: TicketBigDot(),
                                ),
                                Positioned(
                                  top: -13,
                                  right: -30,
                                  child: TicketBigDot(),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 30),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          Expanded(
                            child: TicketDestInfo(belowTitle: date, upTitle: 'Date', upTitleColor: Colors.black, belowTitleColor: Colors.grey),
                          ),
                          Expanded(
                            child: TicketDestInfo(belowTitle: 'Departure time', belowTitleColor: Colors.grey, upTitle: departureTime, upTitleColor: Colors.black, alignment: CrossAxisAlignment.center),
                          ),
                          Expanded(
                            child: TicketDestInfo(belowTitle: 'Number', upTitle: number.toString(), upTitleColor: Colors.black, belowTitleColor: Colors.grey, alignment: CrossAxisAlignment.end),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 30),
                    Container(
                      height: 1,
                      width: double.infinity,
                      color: Colors.grey.shade300,
                    ),
                    SizedBox(height: 30),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: TicketDetailRow(firstTitle: passengerName, secondTitle: passengerNumber, isBigTitle: true, textColor: Colors.black),
                    ),
                    SizedBox(height: 5),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: TicketDetailRow(firstTitle: 'Passenger', secondTitle: 'Passport', textColor: Colors.grey),
                    ),
                    SizedBox(height: 30),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Ticketdashwidget(randomNumber: 20, dashColor: Colors.grey.shade400, dashWidth: 7),
                    ),
                    SizedBox(height: 30),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: TicketDetailRow(firstTitle: eTicketNumber, secondTitle: bookingCode, isBigTitle: true, textColor: Colors.black),
                    ),
                    SizedBox(height: 5),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: TicketDetailRow(firstTitle: 'Number of E-ticket', secondTitle: 'Booking code', textColor: Colors.grey),
                    ),
                    SizedBox(height: 30),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Ticketdashwidget(randomNumber: 20, dashColor: Colors.grey.shade400, dashWidth: 7),
                    ),
                    SizedBox(height: 30),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: TicketDetailRow(firstTitle: visaCardNumber, secondTitle: price, showVisaCard: true, isBigTitle: true, textColor: Colors.black),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: TicketDetailRow(firstTitle: 'Payment method', secondTitle: 'Price', textColor: Colors.grey),
                    ),
                    SizedBox(height: 30),
                    Container(
                      height: 1,
                      width: double.infinity,
                      color: Colors.grey.shade300,
                    ),
                    SizedBox(height: 30),
                    Container(
                      height: 100,
                      width: double.infinity,
                      margin: EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.asset(AppStrings.barCode, fit: BoxFit.cover),
                      ),
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: TicketWidget(ticket: ticketList[ticketIndex], isTicketsScreen: true),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
