class Note {
  const Note({this.title = 'No title', this.description = 'No description'});

  final String? title;
  final String? description;

  factory Note.fromJson(Map<String, dynamic> json) {
    return Note(
      title: json['title'],
      description: json['description'],
    );
  }
}
