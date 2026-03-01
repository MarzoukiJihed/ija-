class EArrays {

  static List<String> standardFilters = [
    'All',
    ...eventTypes.map((type) => type),
  ];

  static const List<String> eventTypes = [
    'Art',
    'Music',
    'Sports',
    'Fashion',
    'Technology',
    'Travel',
    'Education',
    'Others',
  ];
}