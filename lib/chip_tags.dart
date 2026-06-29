import 'package:flutter/material.dart';

class FlutterChipsTags extends StatefulWidget {
  const FlutterChipsTags({super.key});

  @override
  State<FlutterChipsTags> createState() => FlutterChipsTagsState();
}

class FlutterChipsTagsState extends State<FlutterChipsTags> {
  int tag = 0; // Paintings selected by default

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

                  avatar: CircleAvatar(
                    backgroundColor: Colors.blue.shade100,
                    child: Text(
                      options[index][0], // First letter of each option
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  selected: tag == index,
                  onSelected: (selected) {
                    setState(() {
                      tag = index;
                    });
                  },
                  selectedColor: Colors.blue,
                  backgroundColor: Colors.white,
                  labelStyle: TextStyle(
                    color: tag == index ? Colors.white : Colors.black,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                    side: BorderSide(
                      color: tag == index ? Colors.blue : Colors.grey,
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
