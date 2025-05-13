import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:apoiamais/view/login/login.dart';
import 'package:apoiamais/auth.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  Future<Map<String, dynamic>> fetchUserData() async {
    final doc =
        await FirebaseFirestore.instance.collection('user').doc('userId').get();
    return doc.data() ?? {};
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<Map<String, dynamic>>(
        future: fetchUserData(),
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
                Container(
                  color: Colors.blue[100],
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(height: 250, color: Colors.blue[100]),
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
                        child: CircleAvatar(
                          radius: 50,
                          backgroundImage: NetworkImage(
                            userData['profilePictureUrl'] ?? '',
                          ),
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
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFEF7FF),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: Colors.grey,
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.location_on, size: 16),
                                  const SizedBox(width: 5),
                                  Text(userData['location'] ?? 'Porto'),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFEF7FF),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: Colors.grey,
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.volunteer_activism,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 5),
                                  Text(userData['role'] ?? 'Volunteer'),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        top: 100,
                        right: 20,
                        child: IconButton(
                          icon: const Icon(
                            Icons.logout,
                            size: 30,
                            color: Colors.white,
                          ),
                          onPressed: () {
                            logout(context);
                            // Ação ao clicar no botão
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 60),
                const Divider(
                  thickness: 1,
                  color: Colors.grey,
                  indent: 16,
                  endIndent: 16,
                ),
                Container(
                  color: const Color(0xFFFEF7FF),
                  child: Padding(
                    padding: const EdgeInsets.only(
                      top: 10,
                      left: 16,
                      right: 16,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text(
                          'OVERVIEW',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                children: [
                                  _buildOverviewCard(
                                    'Joined',
                                    userData['joinedDate'] ?? 'N/A',
                                  ),
                                  const SizedBox(height: 10),
                                  _buildOverviewCard(
                                    'Earned',
                                    '${userData['badgesNumber'] ?? 0} badges',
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
                ),
                const SizedBox(height: 20),
                _buildBadgesSection(userData['badges'] ?? []),
              ],
            ),
          );
        },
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
    final colors = [
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.yellow,
      Colors.blue,
      Colors.red,
      Colors.teal,
    ];
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, right: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Divider(
            thickness: 1.1,
            color: Colors.grey,
            indent: 16,
            endIndent: 16,
          ),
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
                    final color = colors[index % colors.length];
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
}
