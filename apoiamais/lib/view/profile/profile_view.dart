import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:apoiamais/view/login/login.dart';
import 'package:apoiamais/auth.dart';
import 'package:intl/intl.dart';

// Define colors at the top of the file
const List<Color> badgeColors = [
  Colors.green,
  Colors.orange,
  Colors.purple,
  Colors.yellow,
  Colors.blue,
  Colors.red,
  Colors.teal,
];

final List<Map<String, dynamic>> achievements = [
  {
    'name': '6-Month Veteran',
    'description': 'Registered for more than 6 months',
    'condition': (userData) {
      try {
        final joinedDate = DateTime.parse(userData['joinedDate']);
        return DateTime.now().difference(joinedDate).inDays >= 180;
      } catch (e) {
        print('Error parsing joinedDate: $e');
        return false;
      }
    },
  },
  {
    'name': '1-Year Veteran',
    'description': 'Registered for more than 1 year',
    'condition': (userData) {
      final joinedDate = DateTime.parse(userData['joinedDate']);
      return DateTime.now().difference(joinedDate).inDays >= 365;
    },
  },
  {
    'name': 'Event Enthusiast',
    'description': 'Participated in more than 5 events',
    'condition': (userData) => userData['events'] >= 5, // No parsing needed
  },
  {
    'name': 'Profile Updater',
    'description': 'Updated your profile picture',
    'condition': (userData) => userData['profilePictureUpdated'] == true,
  },
];

List<String> getUnlockedAchievements(Map<String, dynamic> userData) {
  return achievements
      .where((achievement) => achievement['condition'](userData))
      .map<String>((achievement) => achievement['name'] as String)
      .toList();
}

Future<Map<String, dynamic>> fetchUserData() async {
  final userId = authService.value.currentUser?.uid;
  if (userId == null) {
    throw Exception('User not logged in');
  }

  final doc =
      await FirebaseFirestore.instance.collection('user').doc(userId).get();
  return doc.data() ?? {};
}

Future<void> updateAchievements(
  String userId,
  List<String> unlockedAchievements,
) async {
  try {
    final docRef = FirebaseFirestore.instance.collection('user').doc(userId);

    // Obter os achievements atuais do Firebase
    final doc = await docRef.get();
    final currentAchievements = List<String>.from(doc.data()?['badges'] ?? []);

    // Adicionar novos achievements
    final newAchievements =
        unlockedAchievements
            .where((achievement) => !currentAchievements.contains(achievement))
            .toList();

    if (newAchievements.isNotEmpty) {
      await docRef.update({'badges': FieldValue.arrayUnion(newAchievements)});
    }
  } catch (e) {
    print('Erro ao atualizar achievements: $e');
  }
}

void notifyNewAchievement(BuildContext context, String achievementName) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        'Congratulations! You unlocked the "$achievementName" achievement!',
      ),
    ),
  );
}

void onUserAction(BuildContext context, Map<String, dynamic> userData) async {
  final userId = authService.value.currentUser?.uid;
  if (userId == null) return;

  // Verificar novos achievements
  final unlockedAchievements = getUnlockedAchievements(userData);

  // Atualizar no Firebase
  await updateAchievements(userId, unlockedAchievements);

  // Notificar o usuário
  for (final achievement in unlockedAchievements) {
    notifyNewAchievement(context, achievement);
  }
}

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  late Future<Map<String, dynamic>> _userDataFuture;

  @override
  void initState() {
    super.initState();
    _userDataFuture = fetchUserData();
  }

  void _refreshUserData() {
    setState(() {
      _userDataFuture = fetchUserData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<Map<String, dynamic>>(
        future: _userDataFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text('Error loading data'));
          }
          final userData = snapshot.data!;
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHeader(userData, context),
                const SizedBox(height: 60),
                _buildDivider(),
                _buildOverviewSection(userData),
                const SizedBox(height: 20),
                _buildBadgesSection(userData['badges'] ?? []),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () async {
                    await participateInEvent();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('You participated in an event!'),
                      ),
                    );
                  },
                  child: const Text('Participate in Event'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(Map<String, dynamic> userData, BuildContext context) {
    return Container(
      color: Colors.blue[100],
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(height: 243, color: Colors.blue[100]),
          Positioned(
            top: 180,
            child: Container(
              height: 120,
              width: MediaQuery.of(context).size.width,
              decoration: const BoxDecoration(
                color: Color(0xFFFEF7FF),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
            ),
          ),
          Positioned(
            top: 130,
            left: 20,
            child: Stack(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(
                    (userData['profilePictureUrl'] != null &&
                            userData['profilePictureUrl']!.isNotEmpty)
                        ? userData['profilePictureUrl']
                        : 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSGBeCYOVN4Uc-vRSsIL6tSd9ecfwLXWg2Pkg&s',
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: () => _showEditImageDialog(context),
                    child: const CircleAvatar(
                      radius: 15,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.edit, size: 16, color: Colors.blue),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 240,
            left: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  userData['name'] ?? 'Name Surname',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  '@${userData['username'] ?? 'username'}',
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
          Positioned(
            top: 190,
            left: 160,
            child: Row(
              children: [
                _buildInfoChip(
                  Icons.location_on,
                  userData['location'] ?? 'Porto',
                ),
                const SizedBox(width: 10),
                _buildInfoChip(
                  Icons.volunteer_activism,
                  userData['role'] ?? 'Volunteer',
                ),
              ],
            ),
          ),
          Positioned(
            top: 100,
            right: 20,
            child: IconButton(
              icon: const Icon(Icons.logout, size: 30, color: Colors.white),
              onPressed: () => logout(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF7FF),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey, width: 1),
      ),
      child: Row(
        children: [Icon(icon, size: 16), const SizedBox(width: 5), Text(text)],
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(
      thickness: 1,
      color: Colors.grey,
      indent: 16,
      endIndent: 16,
    );
  }

  Widget _buildOverviewSection(Map<String, dynamic> userData) {
    // Format the joinedDate
    String formattedJoinedDate = 'N/A';
    if (userData['joinedDate'] != null) {
      try {
        final DateTime joinedDate = DateTime.parse(userData['joinedDate']);
        formattedJoinedDate = DateFormat(
          'MMMM yyyy',
        ).format(joinedDate); // e.g., "March 2025"
      } catch (e) {
        print('Error parsing joinedDate: $e');
      }
    }

    return Container(
      color: const Color(0xFFFEF7FF),
      child: Padding(
        padding: const EdgeInsets.only(top: 10, left: 16, right: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'OVERVIEW',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      _buildOverviewCard(
                        'Joined',
                        formattedJoinedDate, // Use the formatted date here
                      ),
                      const SizedBox(height: 10),
                      _buildOverviewCard(
                        'Earned',
                        '${(userData['badges'] as List<dynamic>? ?? []).length} badges',
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    children: [
                      _buildOverviewCard(
                        'Most interested',
                        userData['interest'] ?? 'N/A',
                      ),
                      const SizedBox(height: 10),
                      _buildOverviewCard(
                        'Events',
                        '${userData['events'] ?? 0}',
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildOverviewCard(String title, String value) {
    return Card(
      elevation: 2,
      child: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Text(
                title,
                style: const TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 5),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBadgesSection(List<dynamic> badges) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, right: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildDivider(),
          const SizedBox(height: 20),
          const Text(
            'ACHIEVEMENTS',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children:
                  badges.asMap().entries.map((entry) {
                    final index = entry.key;
                    final badge = entry.value;
                    final color = badgeColors[index % badgeColors.length];
                    return Row(
                      children: [
                        _buildAchievementCircle(badge, color),
                        const SizedBox(width: 10),
                      ],
                    );
                  }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementCircle(String badge, Color color) {
    return Column(
      children: [
        CircleAvatar(
          radius: 40,
          backgroundColor: color,
          child: Text(
            badge[0],
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 5),
        Text(
          badge,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  void logout(BuildContext context) async {
    try {
      await authService.value.signOut();
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    } on FirebaseAuthException catch (e) {
      print(e);
    }
  }

  Future<void> participateInEvent() async {
    final userId = authService.value.currentUser?.uid;
    if (userId == null) throw Exception('User not logged in');

    final docRef = FirebaseFirestore.instance.collection('user').doc(userId);

    // Incrementar o número de eventos
    await docRef.update({'events': FieldValue.increment(1)});

    // Verificar achievements
    final userData = await fetchUserData();
    final unlockedAchievements = getUnlockedAchievements(userData);
    await updateAchievements(userId, unlockedAchievements);

    // Refresh the user data to update the UI
    _refreshUserData();
  }

  void _showEditImageDialog(BuildContext context) {
    final TextEditingController urlController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Edit Profile Picture'),
          content: TextField(
            controller: urlController,
            decoration: const InputDecoration(
              labelText: 'Image URL',
              hintText: 'Enter the new image URL',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                final newUrl = urlController.text.trim();
                if (newUrl.isNotEmpty) {
                  await _updateProfilePictureUrl(newUrl, context);
                }
                Navigator.of(dialogContext).pop();
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _updateProfilePictureUrl(
    String newUrl,
    BuildContext context,
  ) async {
    try {
      final userId = authService.value.currentUser?.uid;
      if (userId == null) throw Exception('User not logged in');

      await FirebaseFirestore.instance.collection('user').doc(userId).update({
        'profilePictureUrl': newUrl,
        'profilePictureUpdated': true, // Marca que a foto foi atualizada
      });

      // Verificar achievements
      final userData = await fetchUserData();
      final unlockedAchievements = getUnlockedAchievements(userData);
      await updateAchievements(userId, unlockedAchievements);

      // Refresh the user data to update the UI
      _refreshUserData();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile picture updated successfully')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to update profile picture: $e')),
      );
    }
  }
}
