import 'package:apoiamais/view/appBar.dart';
import 'package:apoiamais/view/explore/explore_view.dart';
import 'package:apoiamais/view/login/choose_register.dart';
import 'package:apoiamais/view/nav.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:apoiamais/auth.dart';

// Colors
const Color backgroundColor = Color(0xFFF8F1E7);
const Color primaryColor = Color(0xFF601700);
const Color secondaryColor = Color(0xFFA76D60);
const Color lightTextColor = Color(0xFFC2B39F);
const Color borderColor = Color(0xFFD9C9B4);
const Color shadowColor = Color(0x20601700);
const Color formFillColor = Color(0xFFFCFAF7);
const Color mediumTextColor = Color(0xFF6B6255);

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String errorMessage = '';
  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;
  bool _isLoading = false;

  final TextEditingController _controllerEmail = TextEditingController();
  final TextEditingController _controllerPassword = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildExploreButton(),
                  _buildLogo(),
                  const SizedBox(height: 32),
                  _buildUsernameField(),
                  const SizedBox(height: 16),
                  _buildPasswordField(),
                  _buildErrorMessage(),
                  const SizedBox(height: 16),
                  _buildLoginButton(),
                  const SizedBox(height: 16),
                  _buildRegisterButton(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildExploreButton() {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.5,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: borderColor, width: 3),
          ),
        ),
        onPressed: () {
          Navigator.pop(context);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const MaterialApp(
                home: Scaffold(appBar: SharedAppBar(), body: Nav()),
              ),
            ),
          );
        },
        child: Text(
          'Debug',
          style: GoogleFonts.sumana(
            fontSize: 20,
            color: primaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildErrorMessage() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Align(
        alignment: Alignment.center,
        child: Text(
          errorMessage,
          textAlign: TextAlign.center,
          style: GoogleFonts.sumana(
            fontSize: 20,
            color: lightTextColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: 'Apoia',
            style: GoogleFonts.sumana(
              fontSize: 60,
              color: secondaryColor,
              fontWeight: FontWeight.w100,
            ),
          ),
          TextSpan(
            text: '+',
            style: GoogleFonts.sumana(
              fontSize: 60,
              color: primaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUsernameField() {
    return Container(
      width: MediaQuery.of(context).size.width * 0.8,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: shadowColor,
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextFormField(
        controller: _controllerEmail,
        cursorColor: primaryColor,
        decoration: InputDecoration(
          filled: true,
          fillColor: formFillColor,
          hintText: 'Nome de Utilizador',
          hintStyle: GoogleFonts.sumana(
            fontSize: 20,
            color: lightTextColor,
            fontWeight: FontWeight.bold,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
        ),
        style: GoogleFonts.sumana(
          fontSize: 20,
          color: primaryColor,
          fontWeight: FontWeight.bold,
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Por favor insira o nome de utilizador';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildPasswordField() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: shadowColor,
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      width: MediaQuery.of(context).size.width * 0.8,
      child: TextFormField(
        controller: _controllerPassword,
        cursorColor: primaryColor,
        obscureText: _obscurePassword,
        decoration: InputDecoration(
          filled: true,
          fillColor: formFillColor,
          hintText: 'Password',
          hintStyle: GoogleFonts.sumana(
            fontSize: 20,
            color: lightTextColor,
            fontWeight: FontWeight.bold,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
          suffixIcon: IconButton(
            icon: Icon(
              _obscurePassword ? Icons.visibility : Icons.visibility_off,
              color: lightTextColor,
            ),
            onPressed: () {
              setState(() {
                _obscurePassword = !_obscurePassword;
              });
            },
          ),
        ),
        style: GoogleFonts.sumana(
          fontSize: 20,
          color: primaryColor,
          fontWeight: FontWeight.bold,
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Por favor insira a password';
          }
          if (value.length < 8) {
            return 'Password deve ter pelo menos 8 caracteres';
          }
          return null;
        },
      ),
    );
  }

  void login() async {
    try {
      await authService.value.login(
        email: _controllerEmail.text,
        password: _controllerPassword.text,
      );
      if (!mounted) return;
      Navigator.pop(context);
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => MaterialApp(
            home: Scaffold(appBar: SharedAppBar(), body: Nav()),
          ),
        ),
      );
    } on FirebaseAuthException catch (e) {
      setState(() {
        errorMessage = e.code;
      });
    }
  }

  Widget _buildLoginButton() {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.5,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: borderColor, width: 3),
          ),
        ),
        onPressed: _isLoading
            ? null
            : () {
                if (_formKey.currentState!.validate()) {
                  setState(() => _isLoading = true);
                  login();
                  setState(() => _isLoading = false);
                }
              },
        child: _isLoading
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(primaryColor),
                  strokeWidth: 2,
                ),
              )
            : Text(
                'Log in',
                style: GoogleFonts.sumana(
                  fontSize: 20,
                  color: primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }

  Widget _buildRegisterButton() {
    return TextButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => RegisterTypePage()),
        );
      },
      child: Text(
        'Não tens conta? Regista-te!',
        style: GoogleFonts.sumana(
          fontSize: 20,
          color: mediumTextColor,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}