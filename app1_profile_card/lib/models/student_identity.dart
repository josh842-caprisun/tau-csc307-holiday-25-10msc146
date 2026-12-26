class ContactChannel {
  const ContactChannel({
    required this.label,
    required this.value,
    required this.kind,
  });

  final String label;
  final String value;
  final String kind;
}

class StudentIdentity {
  const StudentIdentity({
    required this.fullName,
    required this.initials,
    required this.matricNumber,
    required this.department,
    required this.shortDepartment,
    required this.level,
    required this.session,
    required this.bio,
    required this.interests,
    required this.channels,
  });

  final String fullName;
  final String initials;
  final String matricNumber;
  final String department;
  final String shortDepartment;
  final String level;
  final String session;
  final String bio;
  final List<String> interests;
  final List<ContactChannel> channels;

  static const StudentIdentity joshua = StudentIdentity(
    fullName: 'Adewumi Joshua Oluwaferanmi',
    initials: 'AJ',
    matricNumber: '25/10MSC146',
    department: 'Computer Science',
    shortDepartment: 'Comp. Sci.',
    level: '300 Level',
    session: '2025/26',
    bio:
        'Computer Science undergraduate at Thomas Adewumi University focused on '
        'cross-platform Flutter engineering, clean state architecture, and '
        'practical everyday mobile utilities.',
    interests: ['Flutter', 'Networking', 'Databases', 'Algorithms'],
    channels: [
      ContactChannel(
        label: 'Email',
        value: 'joshua.adewumi@tau.edu.ng',
        kind: 'email',
      ),
      ContactChannel(
        label: 'Phone',
        value: '+234 800 146 2510',
        kind: 'phone',
      ),
      ContactChannel(
        label: 'GitHub',
        value: '@josh842-caprisun',
        kind: 'github',
      ),
    ],
  );
}
