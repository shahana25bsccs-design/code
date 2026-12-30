import 'package:flutter/foundation.dart';

import '../models/models.dart';

/// In-memory state provider for event guest lists and RSVP tracking.
class GuestsProvider extends ChangeNotifier {
  GuestsProvider._();

  static final GuestsProvider instance = GuestsProvider._();

  final List<GuestModel> _guests = [
    const GuestModel(
      id: 'guest-1',
      name: 'Rajesh & Priya Family',
      contact: '+91 98401 11223',
      status: GuestStatus.confirmed,
    ),
    const GuestModel(
      id: 'guest-2',
      name: 'Karthik Subramanian',
      contact: '+91 98402 44556',
      status: GuestStatus.invited,
    ),
    const GuestModel(
      id: 'guest-3',
      name: 'Meenakshi Sundaram',
      contact: 'meenakshi@example.com',
      status: GuestStatus.pending,
    ),
  ];

  List<GuestModel> get guests => List.unmodifiable(_guests);

  int get totalCount => _guests.length;
  int get invitedCount =>
      _guests.where((g) => g.status == GuestStatus.invited).length;
  int get confirmedCount =>
      _guests.where((g) => g.status == GuestStatus.confirmed).length;
  int get pendingCount =>
      _guests.where((g) => g.status == GuestStatus.pending).length;

  void addGuest(GuestModel guest) {
    _guests.insert(0, guest);
    notifyListeners();
  }

  void updateGuest(GuestModel updated) {
    final index = _guests.indexWhere((g) => g.id == updated.id);
    if (index == -1) return;
    _guests[index] = updated;
    notifyListeners();
  }

  void setStatus(String id, GuestStatus status) {
    final index = _guests.indexWhere((g) => g.id == id);
    if (index == -1) return;
    _guests[index] = _guests[index].copyWith(status: status);
    notifyListeners();
  }

  void deleteGuest(String id) {
    _guests.removeWhere((g) => g.id == id);
    notifyListeners();
  }
}
