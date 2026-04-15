class Task {
  final String id;
  final String name;
  final bool isDefault;

  Task({
    required this.id,
    required this.name,
    this.isDefault = false,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'isDefault': isDefault,
      };

  factory Task.fromJson(Map<String, dynamic> json) => Task(
        id: json['id'],
        name: json['name'],
        isDefault: json['isDefault'] ?? false,
      );
}
