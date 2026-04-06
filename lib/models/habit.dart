class Habit {
  Habit({
    required this.name,
    required this.description,
    this.isCompleted = false,
    this.isFavorite = false,
  });

  final String name;
  final String description;
  bool isCompleted;
  bool isFavorite;
}
