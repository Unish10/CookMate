import 'package:material_ui/material_ui.dart';

class FlashscreenWidgets extends StatelessWidget {
  const FlashscreenWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 30),

        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            "KITCHEN STUDIO ONLINE",
            style: TextStyle(fontSize: 10),
          ),
        ),

        const Spacer(),

        Container(
          height: 130,
          width: 130,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(35),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 30,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(35),
            child: Padding(
              padding: const EdgeInsets.all(2),
              child: Image.asset(
                'assets/images/cook_mate.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),

        const SizedBox(height: 20),

        RichText(
          text: const TextSpan(
            children: [
              TextSpan(
                text: "Cook",
                style: TextStyle(
                  fontSize: 38,
                  color: Color(0xffE57B39),
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextSpan(
                text: "Mate",
                style: TextStyle(
                  fontSize: 38,
                  color: Color(0xff7FA45D),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 5),

        const Text(
          "SMART RECIPE BOOK",
          style: TextStyle(letterSpacing: 2, color: Colors.black54),
        ),

        const Spacer(),

        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
          ),
          child: const Text(
            "Warming up the pantry...",
            style: TextStyle(fontSize: 12),
          ),
        ),

        const SizedBox(height: 20),

        const Text(
          "Tap anywhere to enter kitchen →",
          style: TextStyle(color: Colors.black45),
        ),

        const SizedBox(height: 30),
      ],
    );
  }
}
