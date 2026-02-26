class Note {
  String title;
  String content;
  String tag;
  int color;
  String? image;

  Note({
    required this.title,
    required this.content,
    required this.tag,
    required this.color,
    this.image,
  });

  Map<String, dynamic> toMap() {
    return {
      "title": title,
      "content": content,
      "tag": tag,
      "color": color,
      "image": image,
    };
  }

  factory Note.fromMap(Map map) {
    return Note(
      title: map['title'],
      content: map['content'],
      tag: map['tag'],
      color: map['color'],
      image: map['image'],
    );
  }
}
