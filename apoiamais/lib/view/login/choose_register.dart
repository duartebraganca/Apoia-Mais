import 'package:apoiamais/view/login/regi.dart';
import 'package:apoiamais/view/login/login.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
//import 'charity/charity_register_page.dart';
//import 'package:apoiamais/view/login/volunteer_registration.dart';

class RegisterTypePage extends StatefulWidget {
  const RegisterTypePage({super.key});

  @override
  State<RegisterTypePage> createState() => _RegisterTypePageState();
}

class _RegisterTypePageState extends State<RegisterTypePage> {
  bool _showMainText = false;
  bool _showSubText = false;
  bool _showButtons = false;

  @override
  void initState() {
    super.initState();
    _startAnimations();
  }

  void _startAnimations() async {
    // Show the main text after 500ms
    await Future.delayed(const Duration(milliseconds: 500));
    setState(() {
      _showMainText = true;
    });

    // Show the subtext after 1 second
    await Future.delayed(const Duration(milliseconds: 1000));
    setState(() {
      _showSubText = true;
    });

    // Show the buttons after 1.5 seconds
    await Future.delayed(const Duration(milliseconds: 1500));
    setState(() {
      _showButtons = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF4A5759), // A slate-gray background
      body: Stack(
        children: [
          // Background decorative blobs and stars
          Positioned(
            top: 40,
            left: 5,
            child: Image.asset('assets/images/star_big.png', width: 150),
          ),
          Positioned(
            top: 190,
            right: 20,
            child: Image.asset('assets/images/star_medium.png', width: 80),
          ),
          Positioned(
            bottom: 60,
            left: 10,
            child: Image.asset('assets/images/star_small.png', width: 110),
          ),
          Positioned(
            top: -130,
            right: -130,
            child: Image.asset('assets/images/blob1.png', width: 500),
          ),
          Positioned(
            bottom: -100,
            left: -140,
            child: Image.asset('assets/images/blob2.png', width: 650),
          ),

          Center(
            child: Padding(
              padding: const EdgeInsets.only(top: 150.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Main Text Animation
                  AnimatedOpacity(
                    opacity: _showMainText ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 800),
                    child: Text(
                      'Todo o apoio\nnas tuas mãos.',
                      textAlign: TextAlign.left,
                      style: GoogleFonts.sumana(
                        fontSize: 45,
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                        height: 1.0,
                      ),
                    ),
                  ),
                  const SizedBox(height: 50),

                  // Subtext Animation
                  AnimatedOpacity(
                    opacity: _showSubText ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 800),
                    child: Text(
                      'Como queres ajudar?',
                      style: GoogleFonts.sumana(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Buttons Animation
                  AnimatedOpacity(
                    opacity: _showButtons ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 800),
                    child: Column(
                      children: [
                        _styledButton(
                          "Sou voluntário!",
                          const Color(0xFF4A5759),
                          () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (context) => RegisterPage(userType: true),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 10),
                        _styledButton(
                          "Sou uma organização!",
                          const Color(0xff7E4029),
                          () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (context) => RegisterPage(userType: false),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Login Button
                  AnimatedOpacity(
                    opacity: _showButtons ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 800),
                    child: TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginPage(),
                          ),
                        );
                      },
                      child: Text(
                        'Já tens conta? Inicia sessão!',
                        style: GoogleFonts.sumana(
                          fontSize: 16,
                          color: Colors.white,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 33.0),
              child: _buildRedLogo(),
            ),
          ),
        ],
      ),
    );
  }
}

Widget _buildCharityButton(BuildContext context) {
  return SizedBox(
    width: MediaQuery.of(context).size.width * 0.8,
    height: MediaQuery.of(context).size.height * 0.07,
    child: ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => RegisterPage(userType: false),
          ),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFF8F1E7),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50),
          side: const BorderSide(color: Color(0xFFD9C9B4), width: 3),
        ),
      ),
      child: Text(
        'Como Organização!',
        style: GoogleFonts.sumana(
          fontSize: 20,
          color: Color(0xFF7E4029),
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}

Widget _buildVolunteerButton(BuildContext context) {
  return SizedBox(
    width: MediaQuery.of(context).size.width * 0.8,
    height: MediaQuery.of(context).size.height * 0.07,
    child: ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => RegisterPage(userType: true)),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFF8F1E7),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50),
          side: const BorderSide(color: Color(0xFFD9C9B4), width: 3),
        ),
      ),
      child: Text(
        'Como Voluntario!',
        style: GoogleFonts.sumana(
          fontSize: 20,
          color: Color(0xFF002626),
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}

Widget _buildRedLogo() {
  return RichText(
    text: TextSpan(
      children: [
        TextSpan(
          text: 'Apoia',
          style: GoogleFonts.sumana(
            fontSize: 18,
            color: Colors.white70,
            fontWeight: FontWeight.w300,
          ),
        ),
        TextSpan(
          text: '+',
          style: GoogleFonts.sumana(
            fontSize: 18,
            color: const Color(0xff64C8D8),
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  );
}

Widget _styledButton(String text, Color textColor, VoidCallback onPressed) {
  return SizedBox(
    width: 320,
    height: 48,
    child: ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        elevation: 0,
      ),
      child: Text(
        text,
        style: GoogleFonts.sumana(
          fontSize: 16,
          color: textColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}
