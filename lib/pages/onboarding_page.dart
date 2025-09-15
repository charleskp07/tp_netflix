import 'package:flutter/material.dart';
import 'package:netflix/widgets/onboarding.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {

  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.black,
      appBar: AppBar(
        toolbarHeight: 80,
        backgroundColor: Colors.transparent,
        leading: const Image(image: AssetImage("assets/images/symbol.png")),
        actions: [
          TextButton(
            onPressed: () {} ,
            child: Text(
              "PRIVACY",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            )
          ),
 
          TextButton(
            onPressed: () {} ,
            child: Text(
              "SIGN IN",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            )
          ),
          
        ],
      ),
      body: Center(
        child: Stack(
          alignment: AlignmentGeometry.bottomCenter,
          children: [
            PageView(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              children: [
                Onboarding(
                  title: "Unlimited movies, TV shows, and more ",
                  subTitle: "Watch anywhere. Cancel anytime.",
                  image: "assets/images/1.jpg",
                ),
                
                Onboarding(
                  title: "There is a plan for every fa.n",
                  subTitle: "plans starting at \$2.99 /month",
                  image: "assets/images/2.jpg",
                ),
                
                Onboarding(
                  title: "Cancel online anytime",
                  subTitle: "Join today, no raison to wait",
                  image: "assets/images/3.jpg",
                ),
                
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      3,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.only(right: 10),
                        height: 10,
                        width: _currentPage == index ? 20 :  10,
                        decoration: BoxDecoration(
                          color: _currentPage == index ? Colors.red : Colors.white,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Container(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {

                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(10)
                        )
                      ),
                      child: const Text(
                        "Get Started"
                  
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}