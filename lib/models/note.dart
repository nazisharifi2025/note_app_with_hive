import 'package:hive/hive.dart';

part 'note.g.dart';

@HiveType(typeId: 0)
class Note extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  String Content;

  @HiveField(2)
  bool Compleated;

  @HiveField(3)
  DateTime? created_at;

  Note({
    required this.title,
    required this.Content,
    required this.Compleated,
    DateTime? created_at,
  }) : created_at = created_at ?? DateTime.now();
}
