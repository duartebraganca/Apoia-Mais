import 'package:apoiamais/auth.dart';
import 'package:apoiamais/view/appBar.dart';
import 'package:apoiamais/view/nav.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

const Color kBackgroundColor = Color(0xFFF8F1E7);
const Color kPrimaryColor = Color(0xFF601700);
const Color kSecondaryColor = Color(0xFFA76D60);
const Color kTextColor = Color(0xFF6B6255);
const Color kHintTextColor = Color(0xFFC2B39F);
const Color kFillColor = Color(0xFFFCFAF7);
const Color kBorderColor = Color(0xFFD9C9B4);
const Color kShadowColor = Color(0x20601700);

class RegisterPage extends StatefulWidget {
  final bool userType; // 'volunteer' or 'charity'

  const RegisterPage({super.key, required this.userType});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _controllerEmail = TextEditingController();
  final TextEditingController _controllerPassword = TextEditingController();
  final TextEditingController _controllerName = TextEditingController();
  final TextEditingController _controllerAge = TextEditingController();

  String errorMessage = '';
  bool _obscurePassword = true;
  bool _isLoading = false;
  bool _agreeToTerms = false;

  Color get kBackgroundColor =>
      !widget.userType
          ? const Color(0xFFF3E6DE)
          : const Color(0xFFE5ECF1); // Light clay vs misty blue
  Color get kPrimaryColor =>
      !widget.userType
          ? const Color(0xFF8B2C25)
          : const Color(0xFF1C3B5A); // Brick red vs navy
  Color get kSecondaryColor =>
      !widget.userType
          ? const Color(0xFFB05745)
          : const Color(0xFF4B647D); // Terracotta vs slate
  Color get kTextColor =>
      !widget.userType
          ? const Color(0xFF4B3B30)
          : const Color(0xFF37424F); // Charcoal brown vs graphite
  Color get kHintTextColor =>
      !widget.userType
          ? const Color(0xFFA88F80)
          : const Color(0xFF8A9BA8); // Tan vs dusty steel
  Color get kFillColor =>
      !widget.userType
          ? const Color(0xFFF8F2EF)
          : const Color(0xFFF1F5F8); // Warm ivory vs light blue-grey
  Color get kBorderColor =>
      !widget.userType
          ? const Color(0xFFD1B5A9)
          : const Color(0xFFB1C3D1); // Clay beige vs frost steel
  Color get kShadowColor =>
      !widget.userType
          ? const Color(0x308B2C25)
          : const Color(0x301C3B5A); // Transparent clay vs transparent navy

  String? district;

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: Padding(
        padding: const EdgeInsets.all(5.0),
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildLogo(),
                  const SizedBox(height: 20),
                  _buildTitle(),
                  const SizedBox(height: 32),
                  _buildDistrictDropdown(),
                  const SizedBox(height: 16),
                  widget.userType
                      ? Center(
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width * 0.8,
                          child: Row(
                            children: [
                              Expanded(flex: 1, child: _buildNameField()),
                              const SizedBox(width: 16),
                              Expanded(flex: 1, child: _buildAgeField()),
                            ],
                          ),
                        ),
                      )
                      : _buildNameField(),
                  const SizedBox(height: 16),
                  _buildEmailField(),
                  const SizedBox(height: 16),
                  _buildPasswordField(),
                  const SizedBox(height: 16),
                  _buildErrorMessage(),
                  _buildTermsCheckbox(),
                  const SizedBox(height: 10),
                  _buildRegisterButton(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // --- Widget Builders ---

  Widget _buildLogo() {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: 'Apoia',
            style: GoogleFonts.sumana(
              fontSize: 60,
              color: kSecondaryColor,
              fontWeight: FontWeight.w100,
            ),
          ),
          TextSpan(
            text: '+',
            style: GoogleFonts.sumana(
              fontSize: 60,
              color: kPrimaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      widget.userType
          ? 'Criar Conta de Voluntário'
          : 'Criar Conta de Organização',
      style: GoogleFonts.sumana(
        fontSize: 30,
        color: kPrimaryColor,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildNameField() {
    return _buildTextField(
      controller: _controllerName,
      hintText: widget.userType ? 'Nome' : 'Nome da Organização',
      validator:
          (value) =>
              value?.isEmpty ?? true ? 'Por favor insira um Nome valido' : null,
    );
  }

  Widget _buildAgeField() {
    return _buildTextField(
      controller: _controllerAge,
      hintText: 'Idade',
      keyboardType: TextInputType.number,
      validator: (value) {
        if (value?.isEmpty ?? true) return 'Por favor insira a sua idade';
        final age = int.tryParse(value!);
        if (age == null || age <= 13 || age >= 100) return 'Idade Invalida';
        return null;
      },
    );
  }

  Widget _buildEmailField() {
    return _buildTextField(
      controller: _controllerEmail,
      hintText: 'Email',
      keyboardType: TextInputType.emailAddress,
      validator: (value) {
        if (value?.isEmpty ?? true) return 'Por favor insira o seu email';
        if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value!)) {
          return 'Por favor insira um email válido';
        }
        return null;
      },
    );
  }

  Widget _buildPasswordField() {
    return Container(
      width: MediaQuery.of(context).size.width * 0.8,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: kShadowColor,
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextFormField(
        controller: _controllerPassword,
        cursorColor: kPrimaryColor,
        obscureText: _obscurePassword,
        decoration: InputDecoration(
          filled: true,
          fillColor: kFillColor,
          hintText: 'Password',
          hintStyle: _hintTextStyle(),
          border: _inputBorder(),
          suffixIcon: IconButton(
            icon: Icon(
              _obscurePassword ? Icons.visibility : Icons.visibility_off,
              color: kHintTextColor,
            ),
            onPressed:
                () => setState(() => _obscurePassword = !_obscurePassword),
          ),
        ),
        style: _inputTextStyle(),
        validator: (value) {
          if (value?.isEmpty ?? true) return 'Por favor insira a password';
          if (value!.length < 8) {
            return 'Password deve ter pelo menos 8 caracteres';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildErrorMessage() {
    return Text(
      errorMessage,
      style: GoogleFonts.sumana(
        fontSize: 20,
        color: kHintTextColor,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildTermsCheckbox() {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.8,
      child: Row(
        children: [
          Theme(
            data: Theme.of(context).copyWith(
              checkboxTheme: CheckboxThemeData(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
                side: BorderSide(color: kPrimaryColor, width: 1.5),
              ),
            ),
            child: Checkbox(
              value: _agreeToTerms,
              onChanged:
                  (bool? value) =>
                      setState(() => _agreeToTerms = value ?? false),
              activeColor: kPrimaryColor,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: GoogleFonts.sumana(fontSize: 16, color: kTextColor),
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
          backgroundColor: kBackgroundColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: kBorderColor, width: 3),
          ),
        ),
        onPressed: (_isLoading || !_agreeToTerms) ? null : _handleRegister,
        child:
            _isLoading
                ? CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(kPrimaryColor),
                  strokeWidth: 2,
                )
                : Text(
                  'Registar',
                  style: GoogleFonts.sumana(
                    fontSize: 20,
                    color: _agreeToTerms ? kPrimaryColor : kHintTextColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.8,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: kShadowColor,
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        cursorColor: kPrimaryColor,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          filled: true,
          fillColor: kFillColor,
          hintText: hintText,
          hintStyle: _hintTextStyle(),
          border: _inputBorder(),
        ),
        style: _inputTextStyle(),
        validator: validator,
      ),
    );
  }

  TextStyle _hintTextStyle() {
    return GoogleFonts.sumana(
      fontSize: 20,
      color: kHintTextColor,
      fontWeight: FontWeight.bold,
    );
  }

  TextStyle _inputTextStyle() {
    return GoogleFonts.sumana(
      fontSize: 20,
      color: kPrimaryColor,
      fontWeight: FontWeight.bold,
    );
  }

  OutlineInputBorder _inputBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: BorderSide.none,
    );
  }

  // --- Logic Methods ---

  Future<void> _handleRegister() async {
    if (!_formKey.currentState!.validate() || district == null) {
      setState(() {
        errorMessage = "Formulário Invalido";
      });
      return;
    }

    setState(() {
      _isLoading = true;
      errorMessage = '';
    });

    try {
      // Create the user account
      final userCredential = await authService.value.createAccount(
        email: _controllerEmail.text,
        password: _controllerPassword.text,
      );

      // Save user data to Firestore
      final userId = userCredential.user?.uid;
      if (userId != null) {
        await FirebaseFirestore.instance.collection('user').doc(userId).set({
          'name': _controllerName.text,
          'age': _controllerAge.text,
          'email': _controllerEmail.text,
          'joinedDate': DateTime.now().toIso8601String(),
          'badgesNumber': 0,
          'badges': [], // Initialize badges as an empty list
          'events': 0,
          'profilePictureUrl': '', // Add a default or empty profile picture URL
          'location': district ?? 'Unknown', // Use the selected district
          'role': 'Volunteer', // Default role
        });
      }

      // Navigate to the main app
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder:
              (context) => MaterialApp(
                home: Scaffold(appBar: SharedAppBar(), body: Nav()),
              ),
        ),
      );
    } catch (e) {
      setState(() => errorMessage = e.toString());
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Widget _buildDistrictDropdown() {
    return Container(
      width: MediaQuery.of(context).size.width * 0.8,
      height: 60, // Matches the approximate height of TextFormField
      decoration: BoxDecoration(
        color: kFillColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: kShadowColor,
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      alignment: Alignment.center,
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: district,
          isExpanded: true,
          icon: Icon(Icons.arrow_drop_down, color: kPrimaryColor),
          dropdownColor: kFillColor,
          hint: Text('Seleciona um distrito', style: _hintTextStyle()),
          style: _hintTextStyle(),
          items:
              _districts.map((String district) {
                return DropdownMenuItem<String>(
                  value: district,
                  child: Text(district, style: _inputTextStyle()),
                );
              }).toList(),
          onChanged: (value) {
            setState(() {
              district = value!;
            });
          },
        ),
      ),
    );
  }
}
