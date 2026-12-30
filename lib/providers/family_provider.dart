import 'package:flutter/foundation.dart';

import '../models/models.dart';

/// In-memory state provider for family members and shared event plan links.
class FamilyProvider extends ChangeNotifier {
  FamilyProvider._();

  static final FamilyProvider instance = FamilyProvider._();

  final List<FamilyMemberModel> _members = [
    const FamilyMemberModel(
      id: 'fam-1',
      name: 'Lakshmi Narayanan',
      relationship: 'Mother',
      sharedPlanIds: ['sample-pongal', 'sample-kalyanam'],
    ),
    const FamilyMemberModel(
      id: 'fam-2',
      name: 'Suresh Kumar',
      relationship: 'Father',
      sharedPlanIds: ['sample-pongal'],
    ),
    const FamilyMemberModel(
      id: 'fam-3',
      name: 'Ananya Suresh',
      relationship: 'Sister',
      sharedPlanIds: ['sample-kalyanam'],
    ),
  ];

  List<FamilyMemberModel> get members => List.unmodifiable(_members);

  void addMember(FamilyMemberModel member) {
    _members.add(member);
    notifyListeners();
  }

  void updateMember(FamilyMemberModel updated) {
    final index = _members.indexWhere((m) => m.id == updated.id);
    if (index == -1) return;
    _members[index] = updated;
    notifyListeners();
  }

  void toggleSharedPlan(String memberId, String planId) {
    final index = _members.indexWhere((m) => m.id == memberId);
    if (index == -1) return;

    final member = _members[index];
    final updatedIds = List<String>.from(member.sharedPlanIds);
    if (updatedIds.contains(planId)) {
      updatedIds.remove(planId);
    } else {
      updatedIds.add(planId);
    }
    _members[index] = member.copyWith(sharedPlanIds: updatedIds);
    notifyListeners();
  }

  void deleteMember(String id) {
    _members.removeWhere((m) => m.id == id);
    notifyListeners();
  }
}
