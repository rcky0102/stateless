import 'package:flutter/material.dart';

void main() {
  runApp(const AlignmentPlayground());
}

class AlignmentPlayground extends StatelessWidget {
  const AlignmentPlayground({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Rows, Columns & Alignments Demo"),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // -----------------------------------------------------
              // ROW – MAIN AXIS ALIGNMENT
              // -----------------------------------------------------
              const SectionTitle("ROW — mainAxisAlignment"),

              const DemoLabel("MainAxisAlignment.start"),
              _demoRow(MainAxisAlignment.start),

              const DemoLabel("MainAxisAlignment.center"),
              _demoRow(MainAxisAlignment.center),

              const DemoLabel("MainAxisAlignment.end"),
              _demoRow(MainAxisAlignment.end),

              const DemoLabel("MainAxisAlignment.spaceBetween"),
              _demoRow(MainAxisAlignment.spaceBetween),

              const DemoLabel("MainAxisAlignment.spaceAround"),
              _demoRow(MainAxisAlignment.spaceAround),

              const DemoLabel("MainAxisAlignment.spaceEvenly"),
              _demoRow(MainAxisAlignment.spaceEvenly),

              const SizedBox(height: 30),

              // -----------------------------------------------------
              // ROW — CROSS AXIS ALIGNMENT
              // -----------------------------------------------------
              const SectionTitle("ROW — crossAxisAlignment"),

              Container(
                height: 120,
                color: Colors.grey[200],
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: _tallSampleBoxes(),
                ),
              ),
              const DemoLabel("CrossAxisAlignment.start"),

              const SizedBox(height: 10),

              Container(
                height: 120,
                color: Colors.grey[200],
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: _tallSampleBoxes(),
                ),
              ),
              const DemoLabel("CrossAxisAlignment.center"),

              const SizedBox(height: 10),

              Container(
                height: 120,
                color: Colors.grey[200],
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: _tallSampleBoxes(),
                ),
              ),
              const DemoLabel("CrossAxisAlignment.end"),

              const SizedBox(height: 10),

              Container(
                height: 120,
                color: Colors.grey[200],
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: _sampleBoxes(),
                ),
              ),
              const DemoLabel("CrossAxisAlignment.stretch"),

              const SizedBox(height: 40),

              // -----------------------------------------------------
              // COLUMN – MAIN AXIS ALIGNMENT
              // -----------------------------------------------------
              const SectionTitle("COLUMN — mainAxisAlignment"),

              Container(
                height: 200,
                color: Colors.grey[200],
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: _sampleBoxes(),
                ),
              ),
              const DemoLabel("MainAxisAlignment.start"),

              const SizedBox(height: 10),

              Container(
                height: 200,
                color: Colors.grey[200],
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: _sampleBoxes(),
                ),
              ),
              const DemoLabel("MainAxisAlignment.center"),

              const SizedBox(height: 10),

              Container(
                height: 200,
                color: Colors.grey[200],
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: _sampleBoxes(),
                ),
              ),
              const DemoLabel("MainAxisAlignment.end"),

              const SizedBox(height: 10),

              Container(
                height: 200,
                color: Colors.grey[200],
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: _sampleBoxes(),
                ),
              ),
              const DemoLabel("MainAxisAlignment.spaceBetween"),

              const SizedBox(height: 10),

              Container(
                height: 200,
                color: Colors.grey[200],
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: _sampleBoxes(),
                ),
              ),
              const DemoLabel("MainAxisAlignment.spaceAround"),

              const SizedBox(height: 10),

              Container(
                height: 200,
                color: Colors.grey[200],
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: _sampleBoxes(),
                ),
              ),
              const DemoLabel("MainAxisAlignment.spaceEvenly"),

              const SizedBox(height: 40),

              // -----------------------------------------------------
              // COLUMN – CROSS AXIS ALIGNMENT
              // -----------------------------------------------------
              const SectionTitle("COLUMN — crossAxisAlignment"),

              Container(
                height: 150,
                color: Colors.grey[200],
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: _sampleBoxes(),
                ),
              ),
              const DemoLabel("CrossAxisAlignment.start"),

              const SizedBox(height: 10),

              Container(
                height: 150,
                color: Colors.grey[200],
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: _sampleBoxes(),
                ),
              ),
              const DemoLabel("CrossAxisAlignment.center"),

              const SizedBox(height: 10),

              Container(
                height: 150,
                color: Colors.grey[200],
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: _sampleBoxes(),
                ),
              ),
              const DemoLabel("CrossAxisAlignment.end"),

              const SizedBox(height: 10),

              Container(
                height: 150,
                color: Colors.grey[200],
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: _sampleBoxes(),
                ),
              ),
              const DemoLabel("CrossAxisAlignment.stretch"),

              const SizedBox(height: 40),

              // -----------------------------------------------------
              // CENTER & ALIGN
              // -----------------------------------------------------
              const SectionTitle("Center & Align Widgets"),

              Container(
                height: 120,
                color: Colors.grey[300],
                child: const Center(child: Text("This is CENTER")),
              ),

              const SizedBox(height: 20),

              Container(
                height: 150,
                color: Colors.grey[300],
                child: const Align(
                  alignment: Alignment.bottomRight,
                  child: Text("Aligned Bottom Right"),
                ),
              ),

              const SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }

  // ----------------------------------------------
  // REUSABLE WIDGETS
  // ----------------------------------------------

  static Row _demoRow(MainAxisAlignment alignment) {
    return Row(mainAxisAlignment: alignment, children: _sampleBoxes());
  }

  static List<Widget> _sampleBoxes() {
    return const [
      ColoredBox(color: Colors.red, child: SizedBox(width: 40, height: 40)),
      ColoredBox(color: Colors.green, child: SizedBox(width: 40, height: 40)),
      ColoredBox(color: Colors.blue, child: SizedBox(width: 40, height: 40)),
    ];
  }

  static List<Widget> _tallSampleBoxes() {
    return const [
      ColoredBox(color: Colors.red, child: SizedBox(width: 40, height: 80)),
      ColoredBox(color: Colors.green, child: SizedBox(width: 40, height: 60)),
      ColoredBox(color: Colors.blue, child: SizedBox(width: 40, height: 40)),
    ];
  }
}

// ----------------------------------------------
// TITLES & LABELS
// ----------------------------------------------

class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(
        text,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class DemoLabel extends StatelessWidget {
  final String text;
  const DemoLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 16,
          fontStyle: FontStyle.italic,
          color: Colors.black54,
        ),
      ),
    );
  }
}
