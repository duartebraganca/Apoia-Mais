import 'package:apoiamais/main.dart';
import 'package:apoiamais/view/events/events_view.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 74, 87, 89),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Apoia ',
                      style: GoogleFonts.sumana(
                        fontSize: 48,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextSpan(
                      text: '+',
                      style: GoogleFonts.sumana(
                        fontSize: 48,
                        color: Colors.lightBlue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
                Container(
                width: MediaQuery.of(context).size.width * 0.8,
                child: TextField(
                  cursorColor: Colors.lightBlue,
                  decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  hintText: 'Username',
                  hintStyle: GoogleFonts.sumana(
                    fontSize: 20,
                    color: Color.fromARGB(255, 74, 87, 89)
                    fontWeight: FontWeight.w400,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    borderSide: BorderSide(
                    color: Color.fromARGB(255, 65, 100, 129),
                    width: 2.0,
                    ),
                  ),
                  ),
                  style: GoogleFonts.sumana(
                  fontSize: 20,
                  color: Color(0xFF4A5759),
                  fontWeight: FontWeight.w400,
                  ),
                ),
                ),
                SizedBox(height: 16),
                Container(
                width: MediaQuery.of(context).size.width * 0.8,
                child: TextField(
                  cursorColor: Colors.lightBlue,
                  obscureText: true,
                  decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  hintText: 'Password',
                  hintStyle: GoogleFonts.sumana(
                    fontSize: 20,
                    color: Color.fromARGB(255, 74, 87, 89),
                    fontWeight: FontWeight.bold,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    borderSide: BorderSide(
                    color: Color.fromARGB(255, 65, 100, 129),
                    width: 2.0,
                    ),
                  ),
                  ),
                  style: GoogleFonts.sumana(
                  fontSize: 20,
                  color: Color(0xFF4A5759),
                  fontWeight: FontWeight.w400,
                  ),
                ),
                ),
              SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => EventsView()),
                  );
                },
                child: Text('Login'),
              ),
              TextButton(
                onPressed: () {
                  // Navigate to registration page
                },
                child: Text(
                  'Don\'t have an account? Sign up!',
                  style: GoogleFonts.sumana(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}