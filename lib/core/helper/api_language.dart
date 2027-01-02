String getApiLanguage(String languageCode) {
  switch (languageCode) {
    case 'ar':
      return 'ar-SA';
    case 'en':
    default:
      return 'en-US';
  }
}