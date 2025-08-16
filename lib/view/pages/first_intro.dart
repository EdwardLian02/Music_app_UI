import 'package:flutter/material.dart';
import 'package:u_play/view/components/logo.dart';
import 'package:u_play/view/pages/nav_page.dart';

class FirstIntroPage extends StatelessWidget {
  const FirstIntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/background1.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Column(
                children: [
                  // Logo
                  const Padding(
                    padding: EdgeInsets.only(top: 30),
                    child: MyLogo(),
                  ),

                  // Flexible space for the centered text
                  SizedBox(
                    height: constraints.maxHeight * 0.6, // Reserve 40% of space
                    child: const Center(
                      child: Text(
                        "UPlay",
                        style: TextStyle(
                          fontFamily: "Poppins",
                          color: Color.fromRGBO(253, 34, 60, 0.3),
                          fontSize: 150,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  // Last Column - stays at the bottom
                  Expanded(
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 20),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              "Thousand of best tracks and podcasts",
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                color: Color.fromRGBO(255, 255, 255, 1),
                                fontSize: 45,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        const Color.fromRGBO(253, 34, 60, 1),
                                    foregroundColor: Colors.white,
                                    shape: const CircleBorder(),
                                  ),
                                  onPressed: () {
                                    Navigator.pushNamed(context, NavPage.id);
                                  },
                                  child: const Padding(
                                    padding: EdgeInsets.all(20.0),
                                    child: Icon(Icons.arrow_forward),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
