import '../models/child_model.dart';

const List<ChildModel> childrenData = [
  ChildModel(
    name: 'Omar Khalid',
    grade: 'Grade 7C',
    school: 'Al Noor Boys School',
    status: ChildHealthStatus.good,
    statusSubtitle: 'Last clinic visit 3 days ago',
  ),

  ChildModel(
    name: 'Lama Khalid',
    grade: 'Grade 3A',
    school: 'Al Yasmin Girls School',
    status: ChildHealthStatus.consentNeeded,
    statusSubtitle: 'Reply by Thursday',
  ),
];
