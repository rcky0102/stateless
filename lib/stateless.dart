import 'package:flutter/material.dart';

void main() {
  runApp(const MyWidgetsApp());
}

class MyWidgetsApp extends StatelessWidget {
  const MyWidgetsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stateless Widgets Demo',
      debugShowCheckedModeBanner: false,
      home: const WidgetsHomePage(),
    );
  }
}

class WidgetsHomePage extends StatelessWidget {
  const WidgetsHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Stateless Widgets Showcase")),
      drawer: const Drawer(child: Center(child: Text("Drawer Menu"))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. TEXT
            const Text(
              "1. Text Widget",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const Text("This is a simple Text widget."),

            const SizedBox(height: 20),

            // 2. ICON
            const Text("2. Icon Widget", style: titleStyle),
            const Icon(Icons.star, size: 40),

            const SizedBox(height: 20),

            // 3. IMAGE
            const Text("3. Image Widget", style: titleStyle),
            Image.network("https://picsum.photos/200", height: 100),

            const SizedBox(height: 20),

            // 4. SIZEDBOX
            const Text("4. SizedBox", style: titleStyle),
            Container(color: Colors.blue, height: 50),
            const SizedBox(height: 10),
            Container(color: Colors.red, height: 50),

            const SizedBox(height: 20),

            // 5. DIVIDER
            const Text("5. Divider", style: titleStyle),
            const Divider(thickness: 2),

            const SizedBox(height: 20),

            // 6. PADDING
            const Text("6. Padding", style: titleStyle),
            const Padding(
              padding: EdgeInsets.all(12),
              child: Text("This text has padding."),
            ),

            const SizedBox(height: 20),

            // 7. CENTER
            const Text("7. Center", style: titleStyle),
            Center(
              child: Container(color: Colors.green, width: 80, height: 40),
            ),

            const SizedBox(height: 20),

            // 8. ALIGN
            const Text("8. Align", style: titleStyle),
            Container(
              color: Colors.yellow,
              height: 80,
              child: const Align(
                alignment: Alignment.bottomRight,
                child: Text("Bottom Right"),
              ),
            ),

            const SizedBox(height: 20),

            // 9. CONTAINER
            const Text("9. Container", style: titleStyle),
            Container(
              width: double.infinity,
              height: 60,
              color: Colors.teal,
              alignment: Alignment.center,
              child: const Text(
                "Container Example",
                style: TextStyle(color: Colors.white),
              ),
            ),

            const SizedBox(height: 20),

            // 10. ROW & COLUMN
            const Text("10. Row & Column", style: titleStyle),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [Text("A"), Text("B"), Text("C")],
            ),
            const SizedBox(height: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [Text("One"), Text("Two"), Text("Three")],
            ),

            const SizedBox(height: 20),

            // 11. STACK
            const Text("11. Stack", style: titleStyle),
            Stack(
              children: [
                Container(color: Colors.blue, width: 120, height: 80),
                const Positioned(top: 10, left: 10, child: Text("Stacked")),
              ],
            ),

            const SizedBox(height: 20),

            // 12. CARD
            const Text("12. Card", style: titleStyle),
            const Card(
              elevation: 4,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text("This is a Card widget"),
              ),
            ),

            const SizedBox(height: 20),

            // 13. LIST TILE
            const Text("13. ListTile", style: titleStyle),
            const ListTile(
              leading: Icon(Icons.person),
              title: Text("Rocky"),
              subtitle: Text("Flutter Developer"),
            ),

            const SizedBox(height: 20),

            // 14. BUTTONS
            const Text("14. Buttons", style: titleStyle),
            ElevatedButton(
              onPressed: () {},
              child: const Text("ElevatedButton"),
            ),
            OutlinedButton(
              onPressed: () {},
              child: const Text("OutlinedButton"),
            ),
            TextButton(onPressed: () {}, child: const Text("TextButton")),

            const SizedBox(height: 20),

            // 15. ICONBUTTON
            const Text("15. IconButton", style: titleStyle),
            IconButton(icon: const Icon(Icons.settings), onPressed: () {}),

            const SizedBox(height: 20),

            // 16. GESTURE DETECTOR
            const Text("16. GestureDetector", style: titleStyle),
            GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text("Tapped!")));
              },
              child: Container(
                padding: const EdgeInsets.all(12),
                color: Colors.amber,
                child: const Text("Tap me"),
              ),
            ),

            const SizedBox(height: 20),

            // 17. INKWELL
            const Text("17. InkWell", style: titleStyle),
            InkWell(
              onTap: () {},
              child: const Padding(
                padding: EdgeInsets.all(12),
                child: Text("InkWell with ripple"),
              ),
            ),

            const SizedBox(height: 20),

            // 18. CIRCLE AVATAR
            const Text("18. CircleAvatar", style: titleStyle),
            const CircleAvatar(
              radius: 30,
              backgroundColor: Colors.blue,
              child: Icon(Icons.person, size: 30),
            ),

            const SizedBox(height: 20),

            // 19. RICH TEXT
            const Text("19. RichText", style: titleStyle),
            RichText(
              text: const TextSpan(
                style: TextStyle(color: Colors.black),
                children: [
                  TextSpan(text: "Hello "),
                  TextSpan(
                    text: "Flutter!",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 20. GRID VIEW
            const Text("20. GridView", style: titleStyle),
            SizedBox(
              height: 150,
              child: GridView.count(
                crossAxisCount: 3,
                children: List.generate(
                  6,
                  (index) => Container(
                    margin: const EdgeInsets.all(4),
                    color: Colors.deepPurple[100],
                    child: Center(child: Text("Item ${index + 1}")),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 21. CLIPRRECT
            const Text("21. ClipRRect", style: titleStyle),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network("https://picsum.photos/200", height: 80),
            ),

            const SizedBox(height: 20),

            // 22. OPACITY
            const Text("22. Opacity", style: titleStyle),
            Opacity(
              opacity: 0.5,
              child: Container(
                height: 40,
                color: Colors.red,
                child: const Center(child: Text("Half transparent")),
              ),
            ),

            const SizedBox(height: 20),

            // 23. TRANSFORM
            const Text("23. Transform", style: titleStyle),
            Transform.rotate(
              angle: 0.2,
              child: Container(
                color: Colors.blue,
                padding: const EdgeInsets.all(8),
                child: const Text("Rotated"),
              ),
            ),

            const SizedBox(height: 20),

            // 24. HERO (requires navigation)
            const Text("24. Hero (basic)", style: titleStyle),
            const Hero(tag: "heroIcon", child: Icon(Icons.star, size: 60)),

            const SizedBox(height: 20),

            // 25. PLACEHOLDER
            const Text("25. Placeholder", style: titleStyle),
            const SizedBox(height: 60, child: Placeholder()),

            const SizedBox(height: 20),

            // 26. WRAP
            const Text("26. Wrap", style: titleStyle),
            Wrap(
              spacing: 8,
              children: const [
                Chip(label: Text("One")),
                Chip(label: Text("Two")),
                Chip(label: Text("Three")),
              ],
            ),

            const SizedBox(height: 20),

            // 27. CHIP
            const Text("27. Chip", style: titleStyle),
            const Chip(label: Text("I am a chip")),
          ],
        ),
      ),
    );
  }
}

/// Reusable text style
const titleStyle = TextStyle(fontSize: 20, fontWeight: FontWeight.bold);
