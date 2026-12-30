/// Represents a family member who can be connected to shared celebration plans.
class FamilyMemberModel {
  const FamilyMemberModel({
    required this.id,
    required this.name,
    required this.relationship,
    this.sharedPlanIds = const [],
  });

  final String id;
  final String name;
  final String relationship;
  final List<String> sharedPlanIds;

  FamilyMemberModel copyWith({
    String? name,
    String? relationship,
    List<String>? sharedPlanIds,
  }) {
    return FamilyMemberModel(
      id: id,
      name: name ?? this.name,
      relationship: relationship ?? this.relationship,
      sharedPlanIds: sharedPlanIds ?? this.sharedPlanIds,
    );
  }
}
