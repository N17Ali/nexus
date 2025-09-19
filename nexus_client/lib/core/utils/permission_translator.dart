String translatePermissionToPersian(String permission) {
  final parts = permission.split('.');
  if (parts.length < 3) {
    return permission;
  }

  final subject = parts[1];
  final action = parts[2];

  const subjectTranslations = {
    'Users': 'کاربران',
    'Roles': 'نقش‌ها',
    'Sites': 'سایت‌ها',
    'Production': 'تولید',
  };

  const actionTranslations = {'View': 'مشاهده', 'Manage': 'مدیریت'};

  final translatedSubject = subjectTranslations[subject] ?? subject;
  final translatedAction = actionTranslations[action] ?? action;

  return '$translatedAction $translatedSubject';
}
