class Note {
  int? id;
  String text;
  String? image;

  Note({
    this.id,
    required this.text,
    this.image,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'text': text,
      'image': image,
    };
  }

  factory Note.fromMap(Map map) {
    return Note(
      id: map['id'],
      text: map['text'],
      image: map['image'],
    );
  }
}