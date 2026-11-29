
class ProjectModel {
  final String title;
  final String description;
  final String category;
  final String status;
  final String technologies;
  final String image;
  final String githubUrl;
  final String liveUrl;
  final String downloadUrl;

  const ProjectModel({
    required this.title,
    required this.description,
    required this.category,
    required this.status,
    required this.technologies,
    required this.image,
    required this.githubUrl,
    required this.liveUrl,
    this.downloadUrl = '',
  });
}

