class Patient {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final DateTime? dateOfBirth; // ahora opcional
  final String address;
  final String? bloodType;
  final List<String>? allergies;
  final DateTime? createdAt;

  Patient({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    this.dateOfBirth,
    required this.address,
    this.bloodType,
    this.allergies,
    this.createdAt,
  });

  String get fullName => '$firstName $lastName'.trim();

  factory Patient.fromJson(Map<String, dynamic> json) {
    // si el backend devuelve "name" en vez de firstName/lastName
    String nameFromBackend = (json['name'] as String?) ?? '';
    String first = (json['firstName'] as String?) ?? '';
    String last = (json['lastName'] as String?) ?? '';

    if (first.isEmpty && last.isEmpty && nameFromBackend.isNotEmpty) {
      final parts = nameFromBackend.split(' ');
      first = parts.isNotEmpty ? parts.first : nameFromBackend;
      last = parts.length > 1 ? parts.sublist(1).join(' ') : '';
    }

    // fecha opcional: intenta parsear solo si existe y no es null/empty
    DateTime? dob;
    try {
      final dobRaw = json['dateOfBirth'] as String?;
      if (dobRaw != null && dobRaw.isNotEmpty) {
        dob = DateTime.tryParse(dobRaw);
      }
    } catch (_) {
      dob = null;
    }

    DateTime? created;
    try {
      final createdRaw = json['createdAt'] as String?;
      if (createdRaw != null && createdRaw.isNotEmpty) {
        created = DateTime.tryParse(createdRaw);
      }
    } catch (_) {
      created = null;
    }

    return Patient(
      id: json['id'] as String? ?? '',
      firstName: first,
      lastName: last,
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      dateOfBirth: dob,
      address: json['address'] as String? ?? '',
      bloodType: json['bloodType'] as String?,
      allergies: (json['allergies'] as List<dynamic>?)?.map((e) => e.toString()).toList(),
      createdAt: created,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'phone': phone,
      'dateOfBirth': dateOfBirth?.toIso8601String(),
      'address': address,
      'bloodType': bloodType,
      'allergies': allergies,
      'createdAt': createdAt?.toIso8601String(),
    };
  }
}
