import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:card_swiper/card_swiper.dart';
import 'change_location_page.dart';

class EventsView extends StatefulWidget {
  const EventsView({super.key});

  @override
  State<EventsView> createState() => _EventsViewState();
}

class _EventsViewState extends State<EventsView> {
  bool _isSelectingDistrict = false;
  String? _selectedDistrict = 'Porto';

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Events'),
        actions: [
          IconButton(
            icon: const Icon(Icons.location_on),
            onPressed: () {
              setState(() {
                _isSelectingDistrict = true;
              });
            },
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0, // Keep the nav bar in the same state as the Events page
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.event),
            label: 'Events',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
      body: Stack(
        children: [
          // Main Events Page
          Column(
            children: [
              const SizedBox(height: 16),
              Text(
                'Today in $_selectedDistrict',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Expanded(
                child: StreamBuilder<QuerySnapshot>(
                  stream: _firestore
                      .collection('events')
                      .where('district', isEqualTo: _selectedDistrict)
                      .orderBy('date')
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (snapshot.hasError) return Center(child: Text('Error: ${snapshot.error}'));
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    final events = snapshot.data!.docs;

                    if (events.isEmpty) {
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('No charity events found in this district'),
                          const SizedBox(height: 24),
                          _buildChangeLocationButton(context),
                        ],
                      );
                    }

                    return Column(
                      children: [
                        Expanded(
                          child: Swiper(
                            itemCount: events.length,
                            itemBuilder: (context, index) {
                              final event = events[index];
                              return _buildEventCard(
                                event['title'],
                                event['organization'],
                                event['timePosted'],
                                event['category'],
                                event['imageUrl'],
                                event['time'],
                                event['description'],
                              );
                            },
                            layout: SwiperLayout.STACK,
                            itemWidth: MediaQuery.of(context).size.width * 0.85,
                            itemHeight: MediaQuery.of(context).size.height * 0.75,
                            duration: 300,
                            viewportFraction: 0.82,
                            pagination: const SwiperPagination(
                              margin: EdgeInsets.only(bottom: 20),
                              builder: DotSwiperPaginationBuilder(
                                activeColor: Color(0xFF5BA1AB),
                                color: Color(0xFFEEEEEE),
                                size: 8,
                                activeSize: 10,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        _buildChangeLocationButton(context),
                        const SizedBox(height: 40),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),

          // Change Location Page (overlaid)
          if (_isSelectingDistrict)
            LocationSelectorPage(
              currentDistrict: _selectedDistrict!,
              onDistrictSelected: (district) {
                setState(() {
                  _selectedDistrict = district;
                  _isSelectingDistrict = false;
                });
              },
            ),
        ],
      ),
    );
  }

  Widget _buildEventCard(
    String title,
    String organization,
    String timePosted,
    String category,
    String imageUrl,
    String time,
    String description,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.9,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: const [
            BoxShadow(
              blurRadius: 4,
              color: Color(0x1A000000),
              offset: Offset(0, 2),
            ),
          ],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildEventHeader(organization, timePosted),
              const SizedBox(height: 12),
              Text(
                category.toUpperCase(),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              _buildNetworkImage(imageUrl),
              const SizedBox(height: 12),
              _buildEventTime(time),
              const SizedBox(height: 12),
              Text(description),
              const SizedBox(height: 12),
              _buildActionButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChangeLocationButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: SizedBox(
        width: double.infinity,
        child: OutlinedButton.icon(
          onPressed: () {
            setState(() {
              _isSelectingDistrict = true;
            });
          },
          icon: const Icon(
            Icons.arrow_forward,
            color: Color(0xFF507583),
            size: 20,
          ),
          label: const Text(
            'Change Location',
            style: TextStyle(
              color: Color(0xFF507583),
              fontWeight: FontWeight.w600,
            ),
          ),
          style: OutlinedButton.styleFrom(
            side: const BorderSide(
              color: Color(0xFF507583),
              width: 1,
            ),
            padding: const EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEventHeader(String organization, String timePosted) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.white,
            image: DecorationImage(
              fit: BoxFit.cover,
              image: NetworkImage('https://basededadossocial.s3.amazonaws.com/media/public/logo/SeweWMFK3J1VBurCzrBOpWKg.png'),
            ),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              organization,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'posted $timePosted',
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildEventTime(String timeRange) {
    return Row(
      children: [
        const Text(
          'TIME',
          style: TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(width: 8),
        const Text(
          '..............................',
          style: TextStyle(
            color: Colors.grey,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          timeRange,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildTextButton('+ More', onPressed: () {}),
        _buildIconButton(
          'Location',
          Icons.location_on_outlined,
          onPressed: () {},
        ),
        _buildIconButton('Upvote', Icons.star_outlined, onPressed: () {}),
      ],
    );
  }

  Widget _buildTextButton(String text, {required VoidCallback onPressed}) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        backgroundColor: const Color(0x1A4B39EF),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFF507583),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildIconButton(
    String text,
    IconData icon, {
    required VoidCallback onPressed,
  }) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 16),
      label: Text(text),
      style: TextButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
    );
  }

  Widget _buildNetworkImage(String imageUrl) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.network(
        imageUrl,
        width: double.infinity,
        height: 200,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            height: 200,
            color: Colors.grey[200],
            child: Center(
              child: CircularProgressIndicator(
                value: loadingProgress.expectedTotalBytes != null
                    ? loadingProgress.cumulativeBytesLoaded /
                        loadingProgress.expectedTotalBytes!
                    : null,
              ),
            ),
          );
        },
      ),
    );
  }
}