String mapBackendErrorToPersian(String errorDetail) {
  final Map<String, String> errorMap = {
    'Invalid credentials': 'نام کابری و یا رمز عبور اشتباه است.',
    'Site name cannot be empty': 'نام سایت نمی‌تواند خالی باشد.',
    'Site ID must be positive': 'شناسه سایت باید یک عدد مثبت باشد.',
    'Year is out of valid range': 'مقدار سال وارد شده صحیح نیست.',
    'Month is out of valid range': 'مقدار ماه وارد شده صحیح نیست',
    'Please try again later.': 'عملیات ناموفق. خطای داخلی سرور',
    'Passwords must be at least 6 characters.':
        'رمز عبور شما باید شامل موارد زیر باشد:\nحداقل ۶ کاراکتر\nحداقل یک حرف کوچک انگلیسی (مانند a)\nحداقل یک حرف بزرگ انگلیسی (مانند A)\nحداقل یک کاراکتر ویژه (مانند @ # \$ !)',
    'A record with the same unique value already exists.':
        'موردی با این مشخصات از قبل ثبت شده است',
  };

  final String key = errorMap.keys.firstWhere(
    (k) => errorDetail.contains(k),
    orElse: () => '',
  );

  return key.isNotEmpty
      ? errorMap[key]!
      : 'خطایی رخ داده است. لطفاً دوباره تلاش کنید';
}
