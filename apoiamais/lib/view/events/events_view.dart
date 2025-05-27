import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:intl/intl.dart'; 
import 'detailed_event.dart';
import 'upvote_button.dart';

 
class EventsView extends StatefulWidget {
  const EventsView({super.key});

  @override
  State<EventsView> createState() => _EventsViewState();
}

class _EventsViewState extends State<EventsView> {
  bool _isSelectingDistrict = false;
  
  String? _selectedDistrict = 'Porto';

  final SwiperController _swiperController = SwiperController();


  final List<String> _districts = [
    'Aveiro',
    'Beja',
    'Braga',
    'Bragança',
    'Castelo Branco',
    'Coimbra',
    'Évora',
    'Faro',
    'Guarda',
    'Leiria',
    'Lisboa',
    'Portalegre',
    'Porto',
    'Santarém',
    'Setúbal',
    'Viana do Castelo',
    'Vila Real',
    'Viseu',
  ];

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;


  final Set<String> _upvotedEvents = {};


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBF9F5),
      body:
          _isSelectingDistrict
              ? _buildDistrictSelectionView()
              : _buildEventsListView(),
    );
  }

  Widget _buildEventsListView() {
  return Column(
    children: [
      const SizedBox(height: 16),
      Text(
        'Soon in $_selectedDistrict',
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
              .orderBy('date1')
              .snapshots(),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            final events = snapshot.data!.docs;

            // Preload charity data
            return FutureBuilder<Map<String, Map<String, dynamic>>>(
              future: _preloadCharityData(events),
              builder: (context, charitySnapshot) {
                if (charitySnapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (charitySnapshot.hasError) {
                  return Center(child: Text('Error loading charity data'));
                }

                final charityData = charitySnapshot.data!;

                return Column(
                  children: [
                    Expanded(
                      child: Swiper(
                      itemCount: events.length,
                      itemBuilder: (context, index) {
                        final event = events[index];
                        final charityId = event['charity'].id;
                        final charity = charityData[charityId];

                        final eventId = event.id;
                        final upvotes = event['upvotes'] ?? 0;

                        if (charity == null) {
                          return const Center(child: Text('Charity data not found'));
                        }

                        return _buildEventCard(
                          event['title'],
                          charity['name'], // Charity name
                          charity['category'], // Charity category
                          charity['imageUrl'], // Charity logo URL
                          event['timePosted'],
                          event['imageUrl'], // Event descriptive image
                          event['date1'],
                          event['date2'],
                          event['description'],
                          event['location'],
                          eventId,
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
                    _buildChangeLocationButton(),
                    const SizedBox(height: 40),
                  ],
                );
              },
            );
          },
        ),     
      ),
    ],
  );
}


Widget _buildEventCard(
  String title,
  String charityName, // Name of the charity
  String charityCategory, // Category of the charity
  String charityImageUrl,
  String timePosted,
  String eventImageUrl,
  Timestamp date1, // Start date and time
  Timestamp date2, // End date and time
  String description,
  GeoPoint location,
  String eventId, // Event ID
) {
  // Format the date and time
  final String formattedStartDate = DateFormat('dd MMM yyyy, HH:mm').format(date1.toDate());
  final String formattedEndDate = DateFormat('dd MMM yyyy, HH:mm').format(date2.toDate());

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
            _buildEventHeader(charityName, timePosted, charityImageUrl), // Use charity name
            const SizedBox(height: 12),
            Text(
              charityCategory.toUpperCase(), // Use charity category
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            _buildNetworkImage(eventImageUrl),
            const SizedBox(height: 12),
            _buildEventTime(formattedStartDate, formattedEndDate),
            const SizedBox(height: 12),
            Text(
              description,
              maxLines: 1, // Limit to 1 line
              overflow: TextOverflow.ellipsis, // Add ellipsis if text overflows
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 12),
            _buildActionButtons(
              location,
              eventId,
              title,
              charityName,
              charityCategory,
              charityImageUrl,
              eventImageUrl,
              description,
              formattedStartDate,
              formattedEndDate,
            ),
          ],
        ),
      ),
    ),
  );
}

    Future<Map<String, Map<String, dynamic>>> _preloadCharityData(
      List<QueryDocumentSnapshot> events) async {
      final Map<String, Map<String, dynamic>> charityData = {};

      // Get all unique charity references
      final charityRefs = events.map((event) => event['charity'] as DocumentReference).toSet();

      // Fetch all charity documents in parallel
      final charityDocs = await Future.wait(charityRefs.map((ref) => ref.get()));

      // Store the charity data in a map
      for (final doc in charityDocs) {
        charityData[doc.id] = {
          'name': doc['name'],
          'category': doc['category'],
          'imageUrl': doc['imageUrl'],
        };
      }

      return charityData;
}


  Widget _buildEventHeader(String organization, String timePosted, String charityImageUrl) {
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
              image: NetworkImage(charityImageUrl),
            ),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 12),
        Expanded( // Wrap the Column with Expanded to prevent overflow
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                organization,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 1, // Limit to 1 line
                overflow: TextOverflow.ellipsis, // Add ellipsis if text overflows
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
        ),
      ],
    );
  }
  

Widget _buildEventTime(String startDate, String endDate) {
  return Row(
    children: [
      const Icon(Icons.access_time, color: Color(0xFF507583), size: 20),
      const SizedBox(width: 8),
      Expanded(
                child: Text(
          '$startDate \n$endDate', // Display the start and end times
          style: const TextStyle(
            color: Color(0xFF507583),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ],
  );
}


  Widget _buildActionButtons(
  GeoPoint location,
  String eventId, // Add event ID
  String title,
  String charityName,
  String charityCategory,
  String charityImageUrl,
  String eventImageUrl,
  String description,
  String formattedStartDate,
  String formattedEndDate,
) {

final bool isUpvoted = _upvotedEvents.contains(eventId);

  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      _buildTextButton('+ More', onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => EventDetailsPage(
              title: title,
              charityName: charityName,
              charityCategory: charityCategory,
              charityImageUrl: charityImageUrl,
              eventImageUrl: eventImageUrl,
              description: description,
              formattedStartDate: formattedStartDate,
              formattedEndDate: formattedEndDate,
            ),
          ),
        );
      }),
      _buildIconButton(
        'Location',
        Icons.location_on_outlined,
        onPressed: () {
          _openGoogleMaps(location.latitude, location.longitude);
        },
      ),
      UpvoteButton(
              eventId: eventId,
              initialIsUpvoted: isUpvoted,
              onToggle: _handleUpvoteToggle,
            ),
    ],
  );
}


Future<void> _toggleUpvote(String eventId) async {
  final bool isUpvoted = _upvotedEvents.contains(eventId);

  // Update the local state for the specific event
  setState(() {
    if (isUpvoted) {
      // Remove upvote locally
      _upvotedEvents.remove(eventId);
    } else {
      // Add upvote locally
      _upvotedEvents.add(eventId);
    }
  });

}

void _handleUpvoteToggle(String eventId, bool isUpvoted) async {
  if (isUpvoted) {
    _upvotedEvents.add(eventId);
  } else {
    _upvotedEvents.remove(eventId);
  }

  // Update Firestore in the background
  try {
    final eventRef = _firestore.collection('events').doc(eventId);

    if (isUpvoted) {
      await eventRef.update({'upvotes': FieldValue.increment(1)});
    } else {
      await eventRef.update({'upvotes': FieldValue.increment(-1)});
    }
  } catch (e) {
    print('Error toggling upvote: $e');
  }
}

Future<void> _openGoogleMaps(double latitude, double longitude) async {
  final Uri googleMapsUri = Uri.parse(
    'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude',
  );

  if (await canLaunchUrl(googleMapsUri)) {
    await launchUrl(googleMapsUri, mode: LaunchMode.externalApplication);
  } else {
    // Fallback to browser
    final Uri fallbackUri = Uri.parse(
      'https://www.google.com/maps?q=$latitude,$longitude',
    );
    if (await canLaunchUrl(fallbackUri)) {
      await launchUrl(fallbackUri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not open Google Maps or fallback URL';
    }
  }
}

  Widget _buildChangeLocationButton() {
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

  Widget _buildDistrictSelectionView() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: SingleChildScrollView(
        child: Column(
          children: [
            const Text(
              'Select District',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text(
              'Choose a district to explore local events',
              style: TextStyle(color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            _buildDistrictMapPreview(),
            const SizedBox(height: 24),
            _buildDistrictDropdown(),
            const SizedBox(height: 24),
            _buildCurrentLocationButton(),
            const SizedBox(height: 24),
            _buildContinueButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildDistrictMapPreview() {
  return GestureDetector(
    onTap: () {
      _showFullScreenMap();
    },
    child: Container(
      height: 300,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            blurRadius: 4,
            color: Color(0x20000000),
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: _buildMapImage(),
      ),
    ),
  );
}

Widget _buildMapImage() {
  return Stack(
    children: [
      Image.asset(
        'assets/images/map_placeholder.png',
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
      ),
    ],
  );
}

void _showFullScreenMap() {
  showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.transparent,
        child: GestureDetector(
          onTap: () {
            Navigator.of(context).pop();
          },
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  'assets/images/map_placeholder.png',
                  fit: BoxFit.contain, 
                ),
              ),
              Positioned(
                top: 40,
                right: 20,
                child: IconButton(
                  icon: const Icon(Icons.close, color: Colors.white, size: 30),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}


  Widget _buildDistrictDropdown() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Icon(
                Icons.location_on_outlined,
                color: Color(0xFF5BA1AB),
                size: 24,
              ),
            ),
            Expanded(
              child: DropdownButton<String>(
                value: _selectedDistrict,
                hint: const Text('Select a district from the list'),
                isExpanded: true,
                underline: const SizedBox(),
                items:
                    _districts.map((String district) {
                      return DropdownMenuItem<String>(
                        value: district,
                        child: Text(district),
                      );
                    }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedDistrict = value!;
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentLocationButton() {
    return ElevatedButton.icon(
    onPressed: _useCurrentLocation,
    icon: const Icon(Icons.my_location),
    label: const Text('Use Current Location'),
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color.fromARGB(255, 235, 242, 244),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
    ),
  );
  }

  Future<void> _useCurrentLocation() async {
  try {
    // Check and request location permissions
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Location permissions are permanently denied');
    }

    // Get the current location
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    // Determine the district based on the coordinates
    String detectedDistrict = _getDistrictFromCoordinates(
      position.latitude,
      position.longitude,
    );

    // Update the selected district
    setState(() {
      _selectedDistrict = detectedDistrict;
    });

    // Show a success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Detected district: $detectedDistrict')),
    );
  } catch (e) {
    // Handle errors (e.g., permissions denied, location unavailable)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Error: ${e.toString()}')),
    );
  }
}

String _getDistrictFromCoordinates(double latitude, double longitude) {
  // Example mapping of coordinates to districts
  if (latitude >= 41.15 && latitude <= 41.9 && longitude >= -8.7 && longitude <= -7.9) {
    return 'Porto';
  } else if (latitude >= 38.7 && latitude <= 39.5 && longitude >= -9.5 && longitude <= -8.8) {
    return 'Lisboa';
  } else if (latitude >= 40.2 && latitude <= 41.0 && longitude >= -8.6 && longitude <= -7.8) {
    return 'Coimbra';
  }
  // Add more districts as needed
  return 'Unknown';
}

  Widget _buildContinueButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          setState(() {
            _isSelectingDistrict = false;
          });
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF5BA1AB),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: 3,
        ),
        child: const Text(
          'Continue',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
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
