import 'package:flutter/material.dart';
import 'package:ticket_app/core/theme/app_text_style.dart';
import 'package:ticket_app/data/dummy_data.dart';

class HotelDetailScreen extends StatefulWidget {
  const HotelDetailScreen({super.key});

  @override
  State<HotelDetailScreen> createState() => _HotelDetailScreenState();
}

class _HotelDetailScreenState extends State<HotelDetailScreen> {
  late Map hotel;
  bool isExpanded = false;

  @override
  void didChangeDependencies() {
    final Map? args = ModalRoute.of(context)!.settings.arguments as Map?;
    if (args != null) {
      hotel = args['hotel'];
    }
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    final String image = hotel['image'];
    final String place = hotel['place'];

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            automaticallyImplyLeading: false,
            expandedHeight: 300,
            stretch: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    image,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    top: 40,
                    left: 20,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        height: 50,
                        width: 50,
                        // margin: EdgeInsets.only(left: 20, top: 20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: Colors.white,
                        ),
                        child: Icon(Icons.arrow_back_rounded),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 20,
                    right: 20,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.black.withAlpha(900),
                      ),
                      child: Text(place, style: AppTextStyle.headLineStyle2.copyWith(color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ),
            leading: null,
          ),
          SliverList(
            delegate: SliverChildListDelegate(
              [
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Experience the perfect blend of comfort and convenience at our hotel, where modern amenities and exceptional service await. Each room is a sanctuary of tranquility, offering breathtaking city views and a peaceful retreat from the bustling city life. Whether you're here for business or leisure, our dedicated staff is committed to making your stay unforgettable. Indulge in our world-class dining, relax by the pristine pool, or explore the vibrant local attractions just steps away. Your perfect getaway starts here.Experience the perfect blend of comfort and convenience at our hotel, where modern amenities and exceptional service await. Each room is a sanctuary of tranquility, offering breathtaking city views and a peaceful retreat from the bustling city life. Whether you're here for business or leisure, our dedicated staff is committed to making your stay unforgettable. Indulge in our world-class dining, relax by the pristine pool, or explore the vibrant local attractions just steps away. Your perfect getaway starts here.Experience the perfect blend of comfort and convenience at our hotel, where modern amenities and exceptional service await. Each room is a sanctuary of tranquility, offering breathtaking city views and a peaceful retreat from the bustling city life. Whether you're here for business or leisure, our dedicated staff is committed to making your stay unforgettable. Indulge in our world-class dining, relax by the pristine pool, or explore the vibrant local attractions just steps away. Your perfect getaway starts here.",
                        maxLines: isExpanded ? 50 : 15,
                        overflow: isExpanded ? null : TextOverflow.ellipsis,
                        style: AppTextStyle.headLineStyle3.copyWith(color: Colors.black54),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            isExpanded = !isExpanded;
                          });
                        },
                        child: Text(
                          isExpanded ? 'Show Less' : 'Show More',
                          style: AppTextStyle.headLineStyle3.copyWith(color: Colors.blue),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text('More Images', style: AppTextStyle.headLineStyle2),
                ),
                SizedBox(height: 20),
                Container(
                  height: 150,
                  padding: EdgeInsets.only(left: 16),
                  child: ListView.builder(
                    itemCount: 3,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      final List<String> list = hotelList[index]['images'] as List<String>;
                      return Container(
                        width: 150,
                        margin: EdgeInsets.only(right: 10),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(12),
                          image: DecorationImage(
                            image: AssetImage(list[index]),
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
