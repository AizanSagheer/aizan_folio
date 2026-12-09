class ExternalLinks {
  static const String linkedIn =
      'https://www.linkedin.com/in/aizan-sagheer-46074b11a/';
  static const String github = 'https://github.com/AizanSagheer';
  static const String stackOverflow =
      'https://stackoverflow.com/users/15968808/aizan-sagheer';
  static const String email = 'm.aizan.scheena@gmail.com';

  // Google Drive CV link (replace with hosted PDF later)
  static const String cvDriveLink =
      'https://drive.google.com/file/d/1yTdt3YP6IS1SxUag6rW49tX1oONQeC5o/view?usp=sharing';

  static Uri gmailCompose({String? subject, String? body}) {
    return Uri.https('mail.google.com', '/mail/', {
      'view': 'cm',
      'fs': '1',
      'to': email,
      if (subject != null && subject.isNotEmpty) 'su': subject,
      if (body != null && body.isNotEmpty) 'body': body,
    });
  }
}
