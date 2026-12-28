enum ChildHealthStatus { good, consentNeeded }

class ChildModel {
  final String name;
  final String grade;
  final String school;
  final ChildHealthStatus status;
  final String statusSubtitle;

  const ChildModel({
    required this.name,
    required this.grade,
    required this.school,
    required this.status,
    required this.statusSubtitle,
  });

  String get statusTitle {
    switch (status) {
      case ChildHealthStatus.good:
        return 'All good';

      case ChildHealthStatus.consentNeeded:
        return 'Vaccine consent needed';
    }
  }
}

