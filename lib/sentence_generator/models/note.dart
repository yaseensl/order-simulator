class Note {
  int id;
  String title;
  String content;
  DateTime modifiedTime;

  Note({
    required this.id,
    required this.title,
    required this.content,
    required this.modifiedTime,
  });
}

List<Note> sampleNotes = [
  Note(
    id: 0,
    title: 'Starbucks Order',
    content:
        '1. Chai Tea Latte\n2. Evolution fresh Mighty Watermelon\n3. Pink Drink Starbucks',
    modifiedTime: DateTime(2022, 1, 1, 34, 5),
  ),
  Note(
    id: 1,
    title: 'In-N-Out Order',
    content: '1. Double-Double Meal\n2. Cheeseburger Meal',
    modifiedTime: DateTime(2022, 1, 1, 34, 5),
  ),
  Note(
    id: 2,
    title: 'In-N-Out Order',
    content: '1. Hamburger Meal\n2. Double-Double Meal\n3. Fresh Fries',
    modifiedTime: DateTime(2023, 3, 1, 19, 5),
  ),
  Note(
    id: 3,
    title: 'Starbucks Order',
    content:
        '1. Caffe Mistoe\n2. Honey Almondmilk Flat White\n3. Blueberry Scone\n4. Petitle Vanilla Bean Scone',
    modifiedTime: DateTime(2023, 1, 4, 16, 53),
  ),
  /*Note(
    id: 4,
    title: 'Workout Plan',
    content:
        'Monday:\n- Run 5 miles\n- Yoga class\nTuesday:\n- HIIT circuit training\n- Swimming laps\nWednesday:\n- Rest day\nThursday:\n- Weightlifting\n- Spin class\nFriday:\n- Run 3 miles\n- Pilates class\nSaturday:\n- Hiking\n- Rock climbing',
    modifiedTime: DateTime(2023, 5, 1, 11, 6),
  ),
  Note(
    id: 5,
    title: 'Bucket List',
    content:
        '1. Travel to Japan\n2. Learn to play the guitar\n3. Write a novel\n4. Run a marathon\n5. Start a business',
    modifiedTime: DateTime(2023, 1, 6, 13, 9),
  ),
  Note(
    id: 6,
    title: 'Little pigs',
    content:
        "Once upon a time there were three little pigs who set out to seek their fortune.",
    modifiedTime: DateTime(2023, 3, 7, 11, 12),
  ),
  Note(
    id: 7,
    title: 'Meeting Notes',
    content:
        'Attendees: John, Mary, David\nAgenda:\n- Budget review\n- Project updates\n- Upcoming events',
    modifiedTime: DateTime(2023, 2, 1, 15, 14),
  ),
  Note(
    id: 8,
    title: 'Ideas for Vacation',
    content:
        '1. Visit Grand Canyon\n2. Go on a hot air balloon ride\n3. Try local cuisine\n4. Attend a concert',
    modifiedTime: DateTime(2023, 2, 1, 12, 34),
  ),*/
];

int nextNoteId() => sampleNotes.fold<int>(-1, (max, note) => note.id > max ? note.id : max) + 1;

void addOrderPracticeNote(String store, Iterable<String> items) {
  final counts = <String, int>{};
  for (final item in items) { counts[item] = (counts[item] ?? 0) + 1; }
  if (counts.isEmpty) return;
  final lines = counts.entries.map((entry) => "I would like ${entry.value} × ${entry.key}, please.");
  sampleNotes.add(Note(id: nextNoteId(), title: "$store Order", content: lines.join("\n"), modifiedTime: DateTime.now()));
}
