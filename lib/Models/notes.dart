import 'dart:convert';

class Note {
  final int id;
  String Notes;
  String date;
  Note({
    required this.id,
    required this.Notes,
    required this.date,
  });

  Note copyWith({
    int? id,
    String? Notes,
    String? date,
  }) {
    return Note(
      id: id ?? this.id,
      Notes: Notes ?? this.Notes,
      date: date ?? this.date,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'Notes': Notes,
      'date': date,
    };
  }

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'].toInt() as int,
      Notes: map['Notes'] as String,
      date: map['date'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory Note.fromJson(String source) => Note.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'Note(id: $id, Notes: $Notes, date: $date)';

  @override
  bool operator ==(covariant Note other) {
    if (identical(this, other)) return true;
  
    return 
      other.id == id &&
      other.Notes == Notes &&
      other.date == date;
  }

  @override
  int get hashCode => id.hashCode ^ Notes.hashCode ^ date.hashCode;
}