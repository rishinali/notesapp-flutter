class Note {
  const Note({
    this.id = 'NA',
    this.title = 'No title',
    this.description = 'No description',
  });

  final String? id;
  final String? title;
  final String? description;

  factory Note.fromJson(Map<String, dynamic> json) {
    return Note(
      id: json['id'],
      title: json['title'],
      description: json['description'],
    );
  }
}
