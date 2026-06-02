class UserProfile {
  const UserProfile({
    this.id,
    this.fullName = '',
    this.email = '',
    this.location = '',
    this.aboutMe = '',
    this.workExperience = '',
    this.education = '',
    this.skills = '',
    this.languages = '',
    this.appreciation = '',
    this.resume = '',
  });

  final int? id;
  final String fullName;
  final String email;
  final String location;
  final String aboutMe;
  final String workExperience;
  final String education;
  final String skills;
  final String languages;
  final String appreciation;
  final String resume;

  bool get hasContent {
    return [
      fullName,
      email,
      location,
      aboutMe,
      workExperience,
      education,
      skills,
      languages,
      appreciation,
      resume,
    ].any((value) => value.trim().isNotEmpty);
  }

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'full_name': fullName,
      'email': email,
      'location': location,
      'about_me': aboutMe,
      'work_experience': workExperience,
      'education': education,
      'skills': skills,
      'languages': languages,
      'appreciation': appreciation,
      'resume': resume,
    };
  }

  factory UserProfile.fromMap(Map<String, Object?> map) {
    return UserProfile(
      id: map['id'] as int?,
      fullName: map['full_name'] as String? ?? '',
      email: map['email'] as String? ?? '',
      location: map['location'] as String? ?? '',
      aboutMe: map['about_me'] as String? ?? '',
      workExperience: map['work_experience'] as String? ?? '',
      education: map['education'] as String? ?? '',
      skills: map['skills'] as String? ?? '',
      languages: map['languages'] as String? ?? '',
      appreciation: map['appreciation'] as String? ?? '',
      resume: map['resume'] as String? ?? '',
    );
  }

  UserProfile copyWith({
    int? id,
    String? fullName,
    String? email,
    String? location,
    String? aboutMe,
    String? workExperience,
    String? education,
    String? skills,
    String? languages,
    String? appreciation,
    String? resume,
  }) {
    return UserProfile(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      location: location ?? this.location,
      aboutMe: aboutMe ?? this.aboutMe,
      workExperience: workExperience ?? this.workExperience,
      education: education ?? this.education,
      skills: skills ?? this.skills,
      languages: languages ?? this.languages,
      appreciation: appreciation ?? this.appreciation,
      resume: resume ?? this.resume,
    );
  }
}
