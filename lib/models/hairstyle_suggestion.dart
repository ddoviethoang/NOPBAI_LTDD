class HairstyleSuggestion {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final double matchScore;
  final List<String> features;

  HairstyleSuggestion({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.matchScore,
    required this.features,
  });
}

