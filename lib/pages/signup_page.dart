
import 'package:cookmate_flutter/widgets/signup_widgets.dart';
import 'package:material_ui/material_ui.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  bool hidePassword = true;
  bool hideConfirmPassword = true;
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: const Color(0xffF5F5F5),
        title: const Text(
          "Sign Up",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 15),
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xffA84D1A),
            ),
            child: const Icon(
              Icons.person_outline,
              color: Colors.white,
            ),
          ),
        ],
      ),
      body: SignupContent(
        hidePassword: hidePassword,
        hideConfirmPassword: hideConfirmPassword,
        isChecked: isChecked,
        onPasswordToggle: () {
          setState(() {
            hidePassword = !hidePassword;
          });
        },
        onConfirmPasswordToggle: () {
          setState(() {
            hideConfirmPassword = !hideConfirmPassword;
          });
        },
        onCheckboxChanged: (value) {
          setState(() {
            isChecked = value ?? false;
          });
        },
      ),
    );
  }
}