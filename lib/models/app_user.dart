enum UserRole { administrator, member, technician }

enum AccountStatus { active, pendingApproval, disabled }

class AppUser {
  final String id;
  final String email;
  final String firstName;
  final String? lastName;
  final UserRole role;
  final AccountStatus accountStatus;
  final bool profileCompleted;
  final DateTime createdAt;
  final DateTime? lastSignInAt;

  const AppUser({
    required this.id,
    required this.email,
    required this.firstName,
    this.lastName,
    required this.role,
    required this.accountStatus,
    required this.profileCompleted,
    required this.createdAt,
    this.lastSignInAt,
  });

  String get displayName {
    if (lastName != null && lastName!.isNotEmpty) {
      return '$firstName $lastName';
    }
    return firstName.isNotEmpty ? firstName : email.split('@').first;
  }

  String get initials {
    final first = firstName.isNotEmpty ? firstName[0].toUpperCase() : '';
    final last = (lastName?.isNotEmpty == true)
        ? lastName![0].toUpperCase()
        : '';
    final combined = '$first$last';
    return combined.isNotEmpty ? combined : email[0].toUpperCase();
  }

  String get roleLabel {
    switch (role) {
      case UserRole.administrator:
        return 'Amministratore';
      case UserRole.member:
        return 'Membro della piscina';
      case UserRole.technician:
        return 'Tecnico';
    }
  }

  String get statusLabel {
    switch (accountStatus) {
      case AccountStatus.active:
        return 'Attivo';
      case AccountStatus.pendingApproval:
        return 'In attesa';
      case AccountStatus.disabled:
        return 'Disabilitato';
    }
  }

  AppUser copyWith({
    String? id,
    String? email,
    String? firstName,
    String? lastName,
    bool clearLastName = false,
    UserRole? role,
    AccountStatus? accountStatus,
    bool? profileCompleted,
    DateTime? createdAt,
    DateTime? lastSignInAt,
  }) {
    return AppUser(
      id: id ?? this.id,
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: clearLastName ? null : (lastName ?? this.lastName),
      role: role ?? this.role,
      accountStatus: accountStatus ?? this.accountStatus,
      profileCompleted: profileCompleted ?? this.profileCompleted,
      createdAt: createdAt ?? this.createdAt,
      lastSignInAt: lastSignInAt ?? this.lastSignInAt,
    );
  }
}
