import 'package:birthday_reminder_app/features/birthdays/presentation/widgets/birthday_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:birthday_reminder_app/core/providers/providers.dart';
import 'package:birthday_reminder_app/features/birthdays/data/models/birthday_person.dart';
import 'package:birthday_reminder_app/features/birthdays/presentation/controllers/birthdays_controller.dart';
import 'package:birthday_reminder_app/features/birthdays/presentation/screens/birthday_form_screen.dart';

class BirthdaysScreen extends ConsumerWidget {
  const BirthdaysScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncItems = ref.watch(birthdaysControllerProvider);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,
        titleSpacing: 20,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,

          // 🔥 MUHIM QISM
          statusBarIconBrightness: Brightness.dark, // Android
          statusBarBrightness: Brightness.light, // iOS
        ),
        title: const Text(
          "Yaqinlarim",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
        ),

        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: IconButton(
            onPressed: () {},
            icon: const Icon(Icons.menu),
            style: IconButton.styleFrom(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ),

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: IconButton(
              onPressed: () async {
                final notifService = ref.read(notificationServiceProvider);

                await notifService.ensurePermission();
                await ref.read(birthdaySchedulerProvider).rescheduleAll(now: DateTime.now());

                if (context.mounted) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(const SnackBar(content: Text('Eslatmalar yangilandi!')));
                }

                await notifService.showTestNotification();
              },
              icon: const Icon(Icons.notifications_active_outlined),
              style: IconButton.styleFrom(
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
        ],
      ),
      body: asyncItems.when(
        data: (items) {
          if (items.isEmpty) {
            return const Center(child: Text('No birthdays yet'));
          }

          return ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: items.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final p = items[index];

              return Dismissible(
                key: ValueKey(p.id),
                direction: DismissDirection.endToStart,
                background: Container(
                  color: Theme.of(context).colorScheme.errorContainer,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Icon(
                    Icons.delete_outline,
                    color: Theme.of(context).colorScheme.onErrorContainer,
                  ),
                ),
                confirmDismiss: (_) async {
                  return await showDialog<bool>(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Delete?'),
                          content: Text('Remove ${p.name}?'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: const Text('Cancel'),
                            ),
                            FilledButton(
                              onPressed: () => Navigator.pop(context, true),
                              child: const Text('Delete'),
                            ),
                          ],
                        ),
                      ) ??
                      false;
                },
                onDismissed: (_) {
                  ref.read(birthdaysControllerProvider.notifier).remove(p.id);
                },

                child: BirthdayCard(
                  person: p,
                  onTap: () async {
                    final updated = await Navigator.of(context).push<BirthdayPerson>(
                      MaterialPageRoute(builder: (_) => BirthdayFormScreen(existing: p)),
                    );
                    if (updated != null) {
                      await ref.read(birthdaysControllerProvider.notifier).updatePerson(updated);
                    }
                  },
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final created = await Navigator.of(
            context,
          ).push<BirthdayPerson>(MaterialPageRoute(builder: (_) => const BirthdayFormScreen()));
          if (created != null) {
            await ref.read(birthdaysControllerProvider.notifier).add(created);
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
