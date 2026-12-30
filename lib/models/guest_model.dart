/// RSVP status for an event guest.
enum GuestStatus { invited, confirmed, pending }

/// Represents a guest invited to a festival or family function.
class GuestModel {
  const GuestModel({
    required this.id,
    required this.name,
    required this.contact,
    this.status = GuestStatus.pending,
  });

  final String id;
  final String name;
  final String contact;
  final GuestStatus status;

  GuestModel copyWith({
    String? name,
    String? contact,
    GuestStatus? status,
  }) {
    return GuestModel(
      id: id,
      name: name ?? this.name,
      contact: contact ?? this.contact,
      status: status ?? this.status,
    );
  }
}
