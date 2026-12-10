import 'package:cookmate_flutter/widgets/loginscreen_widgets.dart';
import 'package:material_ui/material_ui.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isHidden = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: const Color(0xffF5F5F5),
        title: const Text(
          "Login",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 15),
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: Color(0xffA84D1A),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person_outline, color: Colors.white),
          ),
        ],
      ),
      body: LoginContent(
        isHidden: isHidden,
        onTogglePassword: () {
          setState(() {
            isHidden = !isHidden;
          });
        },
      ),
    );
  }
}
