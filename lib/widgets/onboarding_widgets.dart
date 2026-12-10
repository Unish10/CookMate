import 'package:cookmate_flutter/pages/login_page.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingContent extends StatelessWidget {
  final PageController controller;
  final int currentIndex;
  final List<Map<String, String>> onboardingData;
  final Function(int) onPageChanged;

  const OnboardingContent({
    super.key,
    required this.controller,
    required this.currentIndex,
    required this.onboardingData,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: controller,
      onPageChanged: onPageChanged,
      itemCount: onboardingData.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.restaurant_menu,
                size: 100,
                color: Colors.orange,
              ),

              const SizedBox(height: 40),

              Text(
                onboardingData[index]["title"]!,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              Text(
                onboardingData[index]["subtitle"]!,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 50),

              ElevatedButton(
                onPressed: () {
                  if (index == 2) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginPage(),
                      ),
                    );
                  } else {
                    controller.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeIn,
                    );
                  }
                },
                child: Text(index == 2 ? "Get Started" : "Next"),
              ),
            ],
          ),
        );
      },
    );
  }
}
