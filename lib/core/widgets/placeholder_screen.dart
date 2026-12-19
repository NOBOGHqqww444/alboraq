import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/current_user_provider.dart';
import '../supabase/supabase_client.dart';
import '../theme/app_dimens.dart';

class PlaceholderScreen extends ConsumerWidget {
  const PlaceholderScreen({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider).valueOrNull;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.pageMargin),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(title, style: textTheme.headlineMedium),
              const SizedBox(height: AppSpacing.md),
              Text(
                user == null
                    ? 'زائر'
                    : '${user.fullName} — ${user.role.arabicLabel}',
                style: textTheme.bodyLarge,
              ),
              if (user != null) ...[
                const SizedBox(height: AppSpacing.lg),
                OutlinedButton(
                  onPressed: () =>
                      ref.read(supabaseClientProvider).auth.signOut(),
                  child: const Text('تسجيل الخروج'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
