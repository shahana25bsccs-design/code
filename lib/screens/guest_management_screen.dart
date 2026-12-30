import 'package:flutter/material.dart';

import '../models/models.dart';
import '../providers/providers.dart';
import '../theme/theme.dart';

/// Guest management screen tracking total, invited, confirmed, and pending
/// guests with add, edit, status change, and delete support.
class GuestManagementScreen extends StatefulWidget {
  const GuestManagementScreen({super.key});

  @override
  State<GuestManagementScreen> createState() => _GuestManagementScreenState();
}

class _GuestManagementScreenState extends State<GuestManagementScreen> {
  GuestStatus? _filterStatus;

  String _statusLabel(GuestStatus status) {
    switch (status) {
      case GuestStatus.invited:
        return 'Invited';
      case GuestStatus.confirmed:
        return 'Confirmed';
      case GuestStatus.pending:
        return 'Pending';
    }
  }

  Color _statusColor(GuestStatus status) {
    switch (status) {
      case GuestStatus.invited:
        return AppColors.maroon;
      case GuestStatus.confirmed:
        return AppColors.success;
      case GuestStatus.pending:
        return AppColors.warning;
    }
  }

  Future<void> _showGuestDialog({GuestModel? existing}) async {
    final nameController = TextEditingController(text: existing?.name ?? '');
    final contactController =
        TextEditingController(text: existing?.contact ?? '');
    var selectedStatus = existing?.status ?? GuestStatus.pending;

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(existing == null ? 'Add Guest' : 'Edit Guest'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                autofocus: true,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Guest Name',
                  prefixIcon: Icon(Icons.person_outline_rounded),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: contactController,
                decoration: const InputDecoration(
                  labelText: 'Phone or Email',
                  prefixIcon: Icon(Icons.contact_phone_outlined),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<GuestStatus>(
                initialValue: selectedStatus,
                decoration: const InputDecoration(labelText: 'Status'),
                items: GuestStatus.values
                    .map(
                      (status) => DropdownMenuItem<GuestStatus>(
                        value: status,
                        child: Text(_statusLabel(status)),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setDialogState(() => selectedStatus = value);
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
    final contact = contactController.text.trim();
    nameController.dispose();
    contactController.dispose();

    if (saved != true || name.isEmpty) return;

    if (existing == null) {
      GuestsProvider.instance.addGuest(
        GuestModel(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          name: name,
          contact: contact,
          status: selectedStatus,
        ),
      );
    } else {
      GuestsProvider.instance.updateGuest(
        existing.copyWith(
          name: name,
          contact: contact,
          status: selectedStatus,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: const Text('Guest List')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showGuestDialog(),
        icon: const Icon(Icons.person_add_alt_1_rounded),
        label: const Text('Add Guest'),
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: GuestsProvider.instance,
          builder: (context, _) {
            final provider = GuestsProvider.instance;
            final guests = _filterStatus == null
                ? provider.guests
                : provider.guests
                    .where((g) => g.status == _filterStatus)
                    .toList();

            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
              children: [
                // Counts summary card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 16,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _CountColumn(
                          label: 'Total',
                          count: provider.totalCount,
                          color: AppColors.maroon,
                        ),
                        _CountColumn(
                          label: 'Invited',
                          count: provider.invitedCount,
                          color: AppColors.maroonLight,
                        ),
                        _CountColumn(
                          label: 'Confirmed',
                          count: provider.confirmedCount,
                          color: AppColors.success,
                        ),
                        _CountColumn(
                          label: 'Pending',
                          count: provider.pendingCount,
                          color: AppColors.warning,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Status filter chips
                Wrap(
                  spacing: 8,
                  children: [
                    ChoiceChip(
                      label: const Text('All'),
                      selected: _filterStatus == null,
                      selectedColor: AppColors.maroon,
                      labelStyle: TextStyle(
                        color: _filterStatus == null
                            ? AppColors.goldSoft
                            : AppColors.textPrimaryLight,
                        fontWeight: FontWeight.w600,
                      ),
                      onSelected: (_) => setState(() => _filterStatus = null),
                    ),
                    ...GuestStatus.values.map((status) {
                      final selected = _filterStatus == status;
                      return ChoiceChip(
                        label: Text(_statusLabel(status)),
                        selected: selected,
                        selectedColor: _statusColor(status),
                        labelStyle: TextStyle(
                          color: selected
                              ? AppColors.white
                              : AppColors.textPrimaryLight,
                          fontWeight: FontWeight.w600,
                        ),
                        onSelected: (_) =>
                            setState(() => _filterStatus = status),
                      );
                    }),
                  ],
                ),
                const SizedBox(height: 12),

                if (guests.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        'No guests match this filter.',
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondaryLight,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                else
                  ...guests.map((guest) {
                    final color = _statusColor(guest.status);
                    return Card(
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        leading: CircleAvatar(
                          backgroundColor: color.withValues(alpha: 0.14),
                          child: Text(
                            guest.name.isNotEmpty
                                ? guest.name[0].toUpperCase()
                                : '?',
                            style: TextStyle(
                              color: color,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        title: Text(
                          guest.name,
                          style: textTheme.titleMedium?.copyWith(
                            color: AppColors.maroon,
                          ),
                        ),
                        subtitle: Text(
                          guest.contact.isNotEmpty
                              ? '${guest.contact}  •  ${_statusLabel(guest.status)}'
                              : _statusLabel(guest.status),
                          style: textTheme.bodySmall,
                        ),
                        trailing: PopupMenuButton<String>(
                          onSelected: (value) {
                            if (value == 'edit') {
                              _showGuestDialog(existing: guest);
                            } else if (value == 'delete') {
                              GuestsProvider.instance.deleteGuest(guest.id);
                            } else {
                              final next = GuestStatus.values.firstWhere(
                                (s) => s.name == value,
                              );
                              GuestsProvider.instance.setStatus(guest.id, next);
                            }
                          },
                          itemBuilder: (context) => [
                            const PopupMenuItem(
                              value: 'invited',
                              child: Text('Mark Invited'),
                            ),
                            const PopupMenuItem(
                              value: 'confirmed',
                              child: Text('Mark Confirmed'),
                            ),
                            const PopupMenuItem(
                              value: 'pending',
                              child: Text('Mark Pending'),
                            ),
                            const PopupMenuDivider(),
                            const PopupMenuItem(
                              value: 'edit',
                              child: Text('Edit'),
                            ),
                            const PopupMenuItem(
                              value: 'delete',
                              child: Text('Delete'),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _CountColumn extends StatelessWidget {
  const _CountColumn({
    required this.label,
    required this.count,
    required this.color,
  });

  final String label;
  final int count;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '$count',
          style: textTheme.headlineMedium?.copyWith(
            color: color,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(label, style: textTheme.labelSmall),
      ],
    );
  }
}
