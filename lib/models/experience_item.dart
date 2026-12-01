class ExperienceItem {
  final String company;
  final String role;
  final String location;
  final String period;
  final String summary;
  final List<String> highlights;
  final String? companyUrl;

  const ExperienceItem({
    required this.company,
    required this.role,
    required this.location,
    required this.period,
    required this.summary,
    required this.highlights,
    this.companyUrl,
  });
}
