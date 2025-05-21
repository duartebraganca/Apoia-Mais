import 'package:apoiamais/view/login/regi.dart';
import 'package:apoiamais/view/login/login.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
//import 'charity/charity_register_page.dart';
//import 'package:apoiamais/view/login/volunteer_registration.dart';

class RegisterTypePage extends StatelessWidget {
  const RegisterTypePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF4A5759), // A slate-gray background
        body: Stack(
          children: [
            // Background decorative blobs and stars
            Positioned(
              //topleft
              top: 40,
              left: 5,
              child: Image.asset('assets/images/star_big.png', width: 150),
            ),
            Positioned(
              //topright
              top: 190,
              right: 20,
              child: Image.asset('assets/images/star_medium.png', width: 80),
            ),
            Positioned(
              //bottomleft
              bottom: 60,
              left: 10,
              child: Image.asset('assets/images/star_small.png', width: 110),
            ),
            Positioned(
              //topright
              top: -130,
              right: -130,
              child: Image.asset('assets/images/blob1.png', width: 500),
            ),
            Positioned(
              //bottomleft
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
                      SizedBox(
                        child: Text(
                          'Toda a ajuda\nnas tuas mãos.',
                          textAlign: TextAlign.left,
                          style: GoogleFonts.sumana(
                            fontSize: 45,
                            color: Colors.white,
                            fontWeight: FontWeight.w400,
                            height: 1.0,
                          ),
                        ),
                      ),
                      SizedBox(height: 50),
                      SizedBox(
                        child: Text(
                          'Como queres ajudar?',
                          style: GoogleFonts.sumana(
                            fontSize: 20,
                            color: Colors.white,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      Column(
                        children: [
                          SizedBox(height: 16),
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
                          SizedBox(height: 10),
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
                      SizedBox(height: 8),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginPage(),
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
                    ]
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
