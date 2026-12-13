import 'package:material_ui/material_ui.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key, required Null Function() onFinish});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _controller = PageController();

  int currentPage = 0;

  final List<Map<String, dynamic>> onboardingData = [
    {
      "title": "Discover Your Style",
      "description": "Find the perfect pair of shoes that matches your personality and style.",
      "icon": Icons.shopping_bag_outlined,
    },
    {
      "title": "Explore Collections",
      "description":
          "Explore different styles, brands and collections all in one place.",
      "icon": Icons.grid_view_rounded,
    },
    {
      "title": "Shop With Ease",
      "description": "Enjoy a simple shopping experience and get your favourite shoes delivered.",
      "icon": Icons.local_shipping_outlined,
    },
  ];

  void nextPage() {
    if (currentPage < onboardingData.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  void skipOnboarding() {
    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),

          child: Column(
            children: [
              // Top section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "ShoesMarket",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  TextButton(
                    onPressed: skipOnboarding,
                    child: const Text(
                      "Skip",
                      style: TextStyle(
                        color: Color(0xFF2563EB),
                        fontSize: 15,
                      ),
                    ),
                  ),
                ],
              ),

              // Onboarding pages
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: onboardingData.length,

                  onPageChanged: (index) {
                    setState(() {
                      currentPage = index;
                    });
                  },

                  itemBuilder: (context, index) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Illustration
                        Container(
                          height: 250,
                          width: 250,

                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                              color: const Color(0xFFE5E7EB),
                            ),
                          ),

                          child: Center(
                            child: Container(
                              height: 150,
                              width: 150,

                              decoration: BoxDecoration(
                                color: const Color(0xFFEAF0FF),
                                borderRadius: BorderRadius.circular(100),
                              ),

                              child: Icon(
                                onboardingData[index]["icon"],
                                size: 85,
                                color: const Color(0xFF2563EB),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 45),

                        // Heading
                        Text(
                          onboardingData[index]["title"],
                          textAlign: TextAlign.center,

                          style: const TextStyle(
                            fontSize: 27,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),

                        const SizedBox(height: 15),

                        // Description
                        Text(
                          onboardingData[index]["description"],
                          textAlign: TextAlign.center,

                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                            height: 1.6,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              // Page indicator dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  onboardingData.length,
                  (index) {
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),

                      margin: const EdgeInsets.symmetric(
                        horizontal: 4,
                      ),

                      height: 8,
                      width: currentPage == index ? 25 : 8,

                      decoration: BoxDecoration(
                        color: currentPage == index
                            ? const Color(0xFF2563EB)
                            : Colors.grey.shade300,

                        borderRadius: BorderRadius.circular(10),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 30),

              // Next / Get Started button
              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(
                  onPressed: nextPage,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB),
                    foregroundColor: Colors.white,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),

                  child: Text(
                    currentPage == onboardingData.length - 1
                        ? "Get Started"
                        : "Next",

                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}
