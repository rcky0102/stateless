import 'package:flutter/material.dart';
import 'package:stateless/second_page.dart';

class Template extends StatelessWidget {
  const Template({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// BODY = main wrapper
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ----------------- CONTAINER EXAMPLE
            Container(
              width: double.infinity,
              height: 100,
              color: Colors.blue[200],
              alignment: Alignment.center,
              child: const Text(
                "Container (like a <div>)",
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),

            const SizedBox(height: 20),

            /// ----------------- ROW EXAMPLE
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 100,
                  height: 100,
                  color: Colors.red[300],
                  alignment: Alignment.center,
                  child: const Text("Box 1"),
                ),
                Container(
                  width: 100,
                  height: 100,
                  color: Colors.green[300],
                  alignment: Alignment.center,
                  child: const Text("Box 2"),
                ),
                Container(
                  width: 100,
                  height: 100,
                  color: Colors.orange[300],
                  alignment: Alignment.center,
                  child: const Text("Box 3"),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// ----------------- COLUMN EXAMPLE
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  height: 60,
                  color: Colors.purple[200],
                  alignment: Alignment.center,
                  child: const Text("Column Box 1"),
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  height: 60,
                  color: Colors.purple[400],
                  alignment: Alignment.center,
                  child: const Text("Column Box 2"),
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  height: 60,
                  color: Colors.purple[600],
                  alignment: Alignment.center,
                  child: const Text("Column Box 3"),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// ----------------- CARD EXAMPLE
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Container(
                padding: const EdgeInsets.all(16),
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Card Title",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "This is a card content with elevation and rounded corners.",
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// ----------------- GRIDVIEW EXAMPLE
            const Text(
              "Grid Example",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: List.generate(4, (index) {
                return Container(
                  alignment: Alignment.center,
                  color: Colors.teal[200 * (index + 1)],
                  child: Text(
                    "Grid Item ${index + 1}",
                    style: const TextStyle(color: Colors.white),
                  ),
                );
              }),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment
                  .spaceBetween, // space between left and right group
              children: [
                /// LEFT ITEM
                Container(
                  width: 100,
                  height: 50,
                  color: Colors.blue,
                  alignment: Alignment.center,
                  child: const Text("Left"),
                ),

                /// RIGHT ITEMS (nested row)
                Row(
                  children: [
                    Container(
                      width: 80,
                      height: 50,
                      color: Colors.red,
                      alignment: Alignment.center,
                      child: const Text("Right 1"),
                    ),
                    const SizedBox(width: 10), // space between right items
                    Container(
                      width: 80,
                      height: 50,
                      color: Colors.green,
                      alignment: Alignment.center,
                      child: const Text("Right 2"),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// ----------------- SPACING EXAMPLES
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(width: 50, height: 50, color: Colors.red),
                Container(width: 50, height: 50, color: Colors.green),
                Container(width: 50, height: 50, color: Colors.blue),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(width: 50, height: 50, color: Colors.purple),
                Container(width: 50, height: 50, color: Colors.orange),
                Container(width: 50, height: 50, color: Colors.pink),
              ],
            ),

            const SizedBox(height: 20),

            /// ----------------- IMAGE & ICON EXAMPLE (FROM ASSETS)
            Row(
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: const DecorationImage(
                      image: AssetImage(
                        "assets/sample_image.png",
                      ), // <-- your asset image
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                const Icon(Icons.favorite, color: Colors.red, size: 50),
                const SizedBox(width: 20),
                const Icon(Icons.share, color: Colors.blue, size: 50),
              ],
            ),

            Container(
              width: double.infinity,
              height: 100,
              color: Colors.blue[200],
              alignment: Alignment.center,
              child: const Text(
                "Styled Text",
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                softWrap: true,

                style: TextStyle(
                  color: Colors.white, // Text color
                  fontSize: 20, // Font size
                  fontWeight: FontWeight
                      .bold, // Thin, Light, Normal, Medium, Bold, etc.
                  fontStyle: FontStyle.italic, // Normal or Italic

                  letterSpacing: 1.5, // Space between letters
                  wordSpacing: 8, // Space between words
                  height: 1.3, // Line height / line spacing

                  decoration: TextDecoration
                      .underline, // underline / lineThrough / overline
                  decorationColor: Colors.yellow, // decoration color
                  decorationThickness: 2, // line thickness
                  decorationStyle:
                      TextDecorationStyle.wavy, // solid, dotted, dashed, etc.

                  backgroundColor: Colors.black, // background highlight

                  shadows: [
                    Shadow(
                      offset: Offset(2, 2),
                      blurRadius: 4,
                      color: Colors.black54,
                    ),
                  ],

                  fontFamily: 'Roboto', // custom or built-in fonts
                ),
              ),
            ),

            Container(
              width: 80,
              height: 50,
              color: Colors.red,
              alignment: Alignment.center,
              child: Image.asset(
                'assets/logo.png', // ← your image path here
                width: 40, // control image size
                height: 40,
                fit: BoxFit.contain, // keeps the image proportional
              ),
            ),

            VerticalDivider(
              color: Colors.grey,
              thickness: 2,
              width: 20, // total width of divider including padding
            ),

            Container(
              width: 100,
              height: 80,
              color: Colors.red,
              alignment: Alignment.center,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset('assets/logo.png', width: 30, height: 30),
                  const SizedBox(height: 5),
                  const Text("Right 1", style: TextStyle(color: Colors.white)),
                ],
              ),
            ),

            Container(
              width: 120,
              height: 50,
              color: Colors.red,
              alignment: Alignment.center,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset('assets/logo.png', width: 25, height: 25),
                  const SizedBox(width: 8),
                  const Text("Right 1", style: TextStyle(color: Colors.white)),
                ],
              ),
            ),

            Container(
              width: 60,
              height: 60,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: AssetImage("assets/avatar.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            Container(
              width: 60,
              height: 60,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.blue,
              ),
              child: const Text(
                "C",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Container(
              width: 60,
              height: 60,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.green,
              ),
              child: const Icon(Icons.chat, color: Colors.white, size: 30),
            ),

            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: const DecorationImage(
                      image: AssetImage("assets/avatar.png"),
                      fit: BoxFit.cover,
                    ),
                    border: Border.all(color: Colors.black54, width: 2),
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  "Chats",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            Column(
              children: [
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: const DecorationImage(
                      image: AssetImage("assets/chat_icon.png"),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 6,
                        spreadRadius: 2,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Chats",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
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

            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SecondPage()),
                );
              },
              child: const Text("Go to Next Page"),
            ),

            IconButton(
              icon: const Icon(Icons.arrow_forward),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SecondPage()),
                );
              },
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const SecondPage()),
                );
              },
              child: const Text("Go to Second Page"),
            ),

            Container(
              margin: const EdgeInsets.symmetric(vertical: 10),
              width: 200,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SecondPage()),
                  );
                },
                child: const Text(
                  "Next Page",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
