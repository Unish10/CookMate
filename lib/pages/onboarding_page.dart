import 'package:cookmate_flutter/widgets/onboarding_widgets.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController controller = PageController();

  int currentIndex = 0;

  final List<Map<String, String>> onboardingData = [
    {
      "title": "Discover Recipes",
      "subtitle": "Browse Veg, Non-Veg, Dessert and Quick Meal recipes easily.",
    },
    {
      "title": "Save Favorites",
      "subtitle":
          "Keep your favorite recipes in one place and access them anytime.",
    },
    {
      "title": "AI Assistant",
      "subtitle": "Get smart recipe suggestions and cooking tips instantly.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: OnboardingContent(
        controller: controller,
        currentIndex: currentIndex,
        onboardingData: onboardingData,
        onPageChanged: (value) {
          setState(() {
            currentIndex = value;
          });
        },
      ),
    );
  }
}
