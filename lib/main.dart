import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Chips Tags',
      home: ChipTagsDemo(),
    );
  }
}

class ChipTagsDemo extends StatefulWidget {
  const ChipTagsDemo({super.key});

  @override
  State<ChipTagsDemo> createState() => _ChipTagsDemoState();
}

class _ChipTagsDemoState extends State<ChipTagsDemo> {
  int selectedTagIndex = 0;

  final List<String> options = [
    'Paintings',
    'Sculptures',
    'Photography',
    'Pencil Sketches',
    'Digital Art',
    'Acrylics',
    'Watercolors',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Chips Tags')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const SizedBox(height: 50),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: List.generate(options.length, (index) {
                return ChoiceChip(
                  label: Text(options[index]),
                  selected: selectedTagIndex == index,
                  onSelected: (selected) {
                    setState(() {
                      selectedTagIndex = index;
                    });
                  },
                  selectedColor: Colors.blue,
                  backgroundColor: Colors.white,
                  labelStyle: TextStyle(
                    color: selectedTagIndex == index
                        ? Colors.white
                        : Colors.black,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                    side: BorderSide(
                      color: selectedTagIndex == index
                          ? Colors.blue
                          : Colors.grey,
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
