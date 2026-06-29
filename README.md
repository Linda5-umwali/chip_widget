# CHIP WIDGET DEMO
## Overview

## What is a chip widget?
In Flutter, Chips are compact visual components that represent attributes, choices, tags, or simple immediate actions. They are perfect for responsive touch interfaces because they encapsulate complex data filtering states into highly interactive visual bubbles.
a chip  is a simple Way to Display Categories and Tags!

## Where Are Chips Used?
Real-World application;

Gmail: Email recipients
spotify: Genres
Shoping Apps: product filters

## Types of Chip widget
### Filter Chip
Allows users to select multiple options from a set of filters, toggle them on/off, and visually see their selected status.

eg. Filtering tags, categories, features

### Choice Chip
Enables single selection from a mutually exclusive list of choices. Selecting one chip automatically deselects the others.

eg. Selecting sizes, colors, sort orders

### Input Chip
Represents user-provided information or a complex entity (like a contact or a menu selection).


eg. Recipient emails, search queries

### Action Chip
Triggers an action or event when tapped. Unlike buttons, ActionChips are meant to be visually integrated inside content rows.


eg. Save Search, Add to Cart, Add to Favorites,Clear All

## Chip Properties
### Label
Displays the chip text.

```
label: Text("Painting")
```
## Avatar
Displays an icon before the text.
```
avatar: CircleAvatar( child: Icon(Icons.palette), )
```
## Onselected
shows whether the chip is active/highlighted
```
selected: tag == index,
                  onSelected: (selected) {
                    setState(() {
                      tag = index;
                    });
                  },
```
## Background colour
A chip Changes it's background color when selected to show the current category you're in.
```
backgroundColor: Colors.orange.shade100
```
## Project main structure 
lib/ 
│ 
├── main.dart 
└── chip_tags.dart

## How to run
1. Clone this repository: `https://github.com/Linda5-umwali/chip_widget.git`
2. Open project in vscode
3. Install dependencies
   `flutter pub get`
4. Run the application
   `flutter run`
   
## Expected results
<img width="223" height="422" alt="image" src="https://github.com/user-attachments/assets/86c6b8cd-94d7-4f49-9942-2ab73d519846" />

In a fully developed application, chips are combined with state management to track the selected category and filtering logic to display only the matching artworks. The artwork data could come from a database like Firebase or another backend service.
<img width="193" height="400" alt="image" src="https://github.com/user-attachments/assets/63e30191-83eb-4cf5-8974-27d4863d0292" />

## Presentation details
Widget presented: Chip widget
Presentation date: 29 June 2026

## Author
Linda Umwali




