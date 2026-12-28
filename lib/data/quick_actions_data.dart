import '../models/quick_action_model.dart';

const List<QuickActionModel> quickActionsData = [
  QuickActionModel(
    title: 'Health record',
    iconPath: 'assets/images/icons/health_record.png',
    route: '/health-record',
  ),

  QuickActionModel(
    title: 'Consents',
    iconPath: 'assets/images/icons/consents.png',
    route: '/consents',
  ),

  QuickActionModel(
    title: 'Book a consult',
    iconPath: 'assets/images/icons/book_consult.png',
    route: '/book-consult',
  ),

  QuickActionModel(
    title: 'Ask the assistant',
    iconPath: 'assets/images/icons/ask_assistant.png',
    route: '/assistant',
  ),
];
