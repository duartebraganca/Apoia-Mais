import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;
  bool _isLoading = false;
  bool _agreeToTerms = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F1E7),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF601700)),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'Apoia',
                          style: GoogleFonts.sumana(
                            fontSize: 50,
                            color: const Color(0xFFA76D60),
                            fontWeight: FontWeight.w100,
                          ),
                        ),
                        TextSpan(
                          text: '+',
                          style: GoogleFonts.sumana(
                            fontSize: 50,
                            color: const Color(0xFF601700),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Criar Conta',
                    style: GoogleFonts.sumana(
                      fontSize: 30,
                      color: const Color(0xFF601700),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 32),
                  _buildNameField(),
                  const SizedBox(height: 16),
                  _buildAgeField(),
                  const SizedBox(height: 16),
                  _buildEmailField(),
                  const SizedBox(height: 16),
                  _buildPasswordField(),
                  const SizedBox(height: 24),
                  _buildTermsCheckbox(),
                  const SizedBox(height: 24),
                  _buildRegisterButton(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAgeField() {
    return Container(
      width: MediaQuery.of(context).size.width * 0.8,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x20601700),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: TextFormField(
        cursorColor: const Color(0xFF601700),
        keyboardType: TextInputType.number, // Shows numeric keyboard
        decoration: InputDecoration(
          filled: true,
          fillColor: const Color(0xFFFCFAF7),
          hintText: 'Idade',
          hintStyle: GoogleFonts.sumana(
            fontSize: 20,
            color: const Color(0xFFC2B39F),
            fontWeight: FontWeight.bold,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
          // ... (keep your existing border styles)
        ),
        style: GoogleFonts.sumana(
          fontSize: 20,
          color: const Color(0xFF601700),
          fontWeight: FontWeight.bold,
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Por favor insira a sua idade';
          }
          final age = int.tryParse(value);
          if (age == null || age <= 13) {
            return 'Idade inválida (deve ser > 12)';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildNameField() {
    return Container(
      width: MediaQuery.of(context).size.width * 0.8,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x20601700),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: TextFormField(
        cursorColor: const Color(0xFF601700),
        decoration: InputDecoration(
          filled: true,
          fillColor: const Color(0xFFFCFAF7),
          hintText: 'Nome de Utilizador',
          hintStyle: GoogleFonts.sumana(
            fontSize: 20,
            color: const Color(0xFFC2B39F),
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
          color: const Color(0xFF601700),
          fontWeight: FontWeight.bold,
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Por favor insira o seu nome';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildEmailField() {
    return Container(
      width: MediaQuery.of(context).size.width * 0.8,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x20601700),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: TextFormField(
        cursorColor: const Color(0xFF601700),
        keyboardType: TextInputType.emailAddress,
        decoration: InputDecoration(
          filled: true,
          fillColor: const Color(0xFFFCFAF7),
          hintText: 'Email',
          hintStyle: GoogleFonts.sumana(
            fontSize: 20,
            color: const Color(0xFFC2B39F),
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
          color: const Color(0xFF601700),
          fontWeight: FontWeight.bold,
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Por favor insira o seu email';
          }
          if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
            return 'Por favor insira um email válido';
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
            color: Color(0x20601700),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      width: MediaQuery.of(context).size.width * 0.8,
      child: TextFormField(
        cursorColor: const Color(0xFF601700),
        obscureText: _obscurePassword,
        decoration: InputDecoration(
          filled: true,
          fillColor: const Color(0xFFFCFAF7),
          hintText: 'Password',
          hintStyle: GoogleFonts.sumana(
            fontSize: 20,
            color: const Color(0xFFC2B39F),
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
              color: const Color(0xFFC2B39F),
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
          color: const Color(0xFF601700),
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

  Widget _buildTermsCheckbox() {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.8,
      child: Row(
        children: [
          Theme(
            data: ThemeData(
              checkboxTheme: CheckboxThemeData(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
                side: const BorderSide(color: Color(0xFF601700), width: 1.5),
              ),
            ),
            child: Checkbox(
              value: _agreeToTerms,
              onChanged: (bool? value) {
                setState(() {
                  _agreeToTerms = value ?? false;
                });
              },
              activeColor: const Color(0xFF601700),
            ),
          ),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: GoogleFonts.sumana(
                  fontSize: 16,
                  color: const Color(0xFF6B6255),
                ),
                children: const [
                  TextSpan(text: 'Eu aceito os '),
                  TextSpan(
                    text: 'Termos de Serviço',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  TextSpan(text: ' e a '),
                  TextSpan(
                    text: 'Política de Privacidade',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRegisterButton() {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.5,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFF8F1E7),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Color(0xFFD9C9B4), width: 3),
          ),
        ),
        onPressed:
            (_isLoading || !_agreeToTerms)
                ? null
                : () {
                  if (_formKey.currentState!.validate()) {
                    setState(() => _isLoading = true);
                    // Here you would handle the registration logic
                    Future.delayed(const Duration(seconds: 2), () {
                      setState(() => _isLoading = false);
                      // Navigate to the next screen after successful registration
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Registo efetuado com sucesso!'),
                          backgroundColor: Color(0xFF601700),
                        ),
                      );
                      Navigator.pop(context);
                    });
                  }
                },
        child:
            _isLoading
                ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Color(0xFF601700),
                    ),
                    strokeWidth: 2,
                  ),
                )
                : Text(
                  'Registar',
                  style: GoogleFonts.sumana(
                    fontSize: 20,
                    color:
                        _agreeToTerms
                            ? const Color(0xFF601700)
                            : const Color(0xFFC2B39F),
                    fontWeight: FontWeight.bold,
                  ),
                ),
      ),
    );
  }
}
