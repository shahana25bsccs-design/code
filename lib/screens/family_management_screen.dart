import 'package:flutter/material.dart';

import '../models/models.dart';
import '../providers/providers.dart';
import '../theme/theme.dart';

/// Family management screen to add/edit/remove members and connect them to
/// shared festival and function plans.
class FamilyManagementScreen extends StatelessWidget {
  const FamilyManagementScreen({super.key});

  static const List<String> _relationships = [
    'Mother',
    'Father',
    'Spouse',
    'Sister',
    'Brother',
    'Child',
    'Grandparent',
    'Relative',
  ];

  Future<void> _showMemberDialog(
    BuildContext context, {
    FamilyMemberModel? existing,
  }) async {
    final nameController = TextEditingController(text: existing?.name ?? '');
    var selectedRelationship = existing?.relationship ?? _relationships.first;

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(existing == null ? 'Add Family Member' : 'Edit Member'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                autofocus: true,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  prefixIcon: Icon(Icons.person_outline_rounded),
                ),
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                initialValue: _relationships.contains(selectedRelationship)
                    ? selectedRelationship
                    : _relationships.last,
                decoration: const InputDecoration(
                  labelText: 'Relationship',
                  prefixIcon: Icon(Icons.groups_outlined),
                ),
                items: _relationships
                    .map(
                      (rel) => DropdownMenuItem<String>(
                        value: rel,
                        child: Text(rel),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setDialogState(() => selectedRelationship = value);
                  }
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(existing == null ? 'Add' : 'Save'),
            ),
          ],
        ),
      ),
    );

    final name = nameController.text.trim();
    nameController.dispose();

    if (saved != true || name.isEmpty) return;

    if (existing == null) {
      FamilyProvider.instance.addMember(
        FamilyMemberModel(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          name: name,
          relationship: selectedRelationship,
        ),
      );
    } else {
      FamilyProvider.instance.updateMember(
        existing.copyWith(name: name, relationship: selectedRelationship),
      );
    }
  }

  Future<void> _manageSharedPlans(
    BuildContext context,
    FamilyMemberModel member,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => SafeArea(
        child: ListenableBuilder(
          listenable: Listenable.merge([
            FamilyProvider.instance,
            PlansProvider.instance,
          ]),
          builder: (context, _) {
            final currentMember = FamilyProvider.instance.members.firstWhere(
              (m) => m.id == member.id,
              orElse: () => member,
            );
            final allPlans = PlansProvider.instance.plans;

            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Share Plans with ${currentMember.name}',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(color: AppColors.maroon),
                  ),
                  const SizedBox(height: 8),
                  if (allPlans.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Text('No saved event plans available yet.'),
                    )
                  else
                    ...allPlans.map((plan) {
                      final isShared =
                          currentMember.sharedPlanIds.contains(plan.id);
                      return CheckboxListTile(
                        value: isShared,
                        activeColor: AppColors.maroon,
                        contentPadding: EdgeInsets.zero,
                        title: Text(plan.title),
                        subtitle: Text(plan.category),
                        onChanged: (_) => FamilyProvider.instance
                            .toggleSharedPlan(currentMember.id, plan.id),
                      );
                    }),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: const Text('Family Members')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showMemberDialog(context),
        icon: const Icon(Icons.person_add_alt_1_rounded),
        label: const Text('Add Member'),
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: FamilyProvider.instance,
          builder: (context, _) {
            final members = FamilyProvider.instance.members;
            if (members.isEmpty) {
              return Center(
                child: Text(
                  'No family members added yet.',
                  style: textTheme.titleMedium?.copyWith(
                    color: AppColors.maroon,
                  ),
                ),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
              itemCount: members.length,
              itemBuilder: (context, index) {
                final member = members[index];
                final sharedCount = member.sharedPlanIds.length;

                return Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    leading: CircleAvatar(
                      backgroundColor: AppColors.maroonSoft,
                      child: Text(
                        member.name.isNotEmpty
                            ? member.name[0].toUpperCase()
                            : '?',
                        style: const TextStyle(
                          color: AppColors.maroon,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    title: Text(
                      member.name,
                      style: textTheme.titleMedium?.copyWith(
                        color: AppColors.maroon,
                      ),
                    ),
                    subtitle: Text(
                      '${member.relationship}  •  $sharedCount shared ${sharedCount == 1 ? 'plan' : 'plans'}',
                      style: textTheme.bodySmall,
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: 'Share event plans',
                          onPressed: () => _manageSharedPlans(context, member),
                          icon: const Icon(
                            Icons.share_outlined,
                            color: AppColors.maroon,
                          ),
                        ),
                        IconButton(
                          tooltip: 'Edit member',
                          onPressed: () =>
                              _showMemberDialog(context, existing: member),
                          icon: const Icon(
                            Icons.edit_outlined,
                            color: AppColors.goldDark,
                          ),
                        ),
                        IconButton(
                          tooltip: 'Remove member',
                          onPressed: () =>
                              FamilyProvider.instance.deleteMember(member.id),
                          icon: const Icon(
                            Icons.delete_outline_rounded,
                            color: AppColors.textSecondaryLight,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
