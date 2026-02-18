import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uyr_doctor/src/features/onboarding/presentation/notifier/onboarding_notifier.dart';

@RoutePage()
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<OnboardingNotifier>(context);
    final data = provider.onboardingData;

    return Scaffold(
      backgroundColor: Color(0xFF00A19D),
      body: SafeArea(
        child: Column(
          children: [
            // Doctor Image Grid
            Expanded(
              flex: 3,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  children: List.generate(8, (index) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        'assets/doctor${index + 1}.png',
                        fit: BoxFit.cover,
                      ),
                    );
                  }),
                ),
              ),
            ),

            // Content with PageView
            Expanded(
              flex: 2,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: Column(
                  children: [
                    Center(
                      child: Container(
                        height: 4,
                        width: 40,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Expanded(
                      child: PageView.builder(
                        controller: provider.pageController,
                        itemCount: data.length,
                        onPageChanged: provider.changePage,
                        itemBuilder: (context, index) {
                          return Column(
                            children: [
                              RichText(
                                textAlign: TextAlign.center,
                                text: TextSpan(
                                  text: '${data[index]['title']} ',
                                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black),
                                  children: [
                                    TextSpan(
                                      text: data[index]['highlight'],
                                      style: TextStyle(color: Color(0xFF00A19D)),
                                    )
                                  ],
                                ),
                              ),
                              SizedBox(height: 12),
                              Text(
                                data[index]['desc']!,
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        data.length,
                            (index) => Dot(isActive: index == provider.currentPage),
                      ),
                    ),
                    // Bottom Navigation Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton(
                          onPressed: () {
                            // Skip to login or home
                          },
                          child: Text('Skip', style: TextStyle(color: Color(0xFF00A19D))),
                        ),

                        FloatingActionButton(
                          backgroundColor: Color(0xFF00A19D),
                          onPressed: provider.nextPage,
                          child: Icon(Icons.arrow_forward),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Dot extends StatelessWidget {
  final bool isActive;
  const Dot({required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 3),
      height: 8,
      width: isActive ? 20 : 8,
      decoration: BoxDecoration(
        color: isActive ? Color(0xFF00A19D) : Colors.grey[300],
        borderRadius: BorderRadius.circular(5),
      ),
    );
  }
}
