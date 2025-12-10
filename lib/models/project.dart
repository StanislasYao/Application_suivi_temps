
// lib/models/project.dart
class Project {
  final String id;
  final String name;

  Project({
    required this.id,
    required this.name,
  });

  // Pour sauvegarde locale (JSON)
  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      id: json['id'] as String,
      name: json['name'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }
}
