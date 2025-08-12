enum AppointmentStatus {
  SCHEDULED,
  CANCELLED,
  COMPLETED,
}

AppointmentStatus appointmentStatusFromString(String status) {
  switch (status.toUpperCase()) {
    case 'SCHEDULED':
      return AppointmentStatus.SCHEDULED;
    case 'CANCELLED':
      return AppointmentStatus.CANCELLED;
    case 'COMPLETED':
      return AppointmentStatus.COMPLETED;
    default:
      return AppointmentStatus.SCHEDULED;
  }
}

String appointmentStatusToString(AppointmentStatus status) {
  return status.toString().split('.').last;
}

class Appointment {
  final String id;
  final String patientId;
  final String doctorId;
  final DateTime dateTime;
  final String reason;
  final int duration; // in minutes
  final AppointmentStatus status;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  Appointment({
    required this.id,
    required this.patientId,
    required this.doctorId,
    required this.dateTime,
    required this.reason,
    this.duration = 30,
    this.status = AppointmentStatus.SCHEDULED,
    this.notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  factory Appointment.fromJson(Map<String, dynamic> json) {
    return Appointment(
      id: json['id'],
      patientId: json['patientId'],
      doctorId: json['doctorId'],
      dateTime: DateTime.parse(json['dateTime']),
      reason: json['reason'] ?? '',
      duration: json['duration'] ?? 30,
      status: appointmentStatusFromString(json['status'] ?? 'SCHEDULED'),
      notes: json['notes'],
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'patientId': patientId,
      'doctorId': doctorId,
      'dateTime': dateTime.toIso8601String(),
      'reason': reason,
      'duration': duration,
      'status': appointmentStatusToString(status),
      'notes': notes,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}
