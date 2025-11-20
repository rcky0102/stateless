import 'package:flutter/material.dart';
import 'package:stateless/second_page.dart';

class Try extends StatelessWidget {
  const Try({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Socmed"), centerTitle: true),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment
                  .spaceBetween, // space between left and right group
              children: [
                /// LEFT ITEM
                Container(
                  width: 100,
                  height: 50,
                  alignment: Alignment.center,
                  child: const Text(
                    "Chats",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                /// RIGHT ITEMS (nested row)
                Row(
                  children: [
                    Container(
                      width: 80,
                      height: 50,
                      alignment: Alignment.center,
                      child: Image.asset(
                        'assets/#', // ← your image path here
                        width: 40, // control image size
                        height: 40,
                        fit: BoxFit.contain, // keeps the image proportional
                      ),
                    ),

                    const SizedBox(width: 10), // space between right items

                    Container(
                      width: 80,
                      height: 50,
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.home, // ← CHANGE THIS TO ANY ICON
                        color: Colors.black,
                        size: 30,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const Divider(
              color: Colors.grey,
              thickness: 2, // line thickness
              indent: 20, // left spacing
              endIndent: 20, // right spacing
              height: 40, // space above + below
            ),

            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Container(
                padding: const EdgeInsets.all(10),
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.blue,
                          ),
                          child: const Text(
                            "RA",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(width: 10),

                        Column(
                          mainAxisSize: MainAxisSize
                              .min, // Let the column wrap content vertically
                          children: [
                            // Name Caption
                            Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              alignment: Alignment.topCenter,
                              child: const Text(
                                "Rocky Adaya",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            // Message Caption
                            Container(
                              alignment: Alignment.center,
                              // Remove fixed height so text can expand horizontally
                              child: const Text(
                                "This is my message for you",
                                textAlign: TextAlign.center,
                                softWrap: false, // Keep it in a single line
                                overflow: TextOverflow
                                    .ellipsis, // Show ... if too long
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SecondPage()),
                );
              },
              child: const Text("Go to Second Page"),
            ),
          ],
        ),
      ),
    );
  }
}
