import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/theme_x.dart';
import '../../../../core/utils/ui.dart';
import '../../../../core/widgets/user_avatar.dart';
import '../../../../data/providers.dart';
import 'composer_sheet.dart';

class ComposerCard extends ConsumerWidget {
  const ComposerCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(currentUserProvider);

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 16),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: context.hairline),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: () => showComposerSheet(context),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              UserAvatar(user: me),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'ما مرامك اليوم يا ${me.firstName}؟',
                  style: context.textStyles.bodyMedium
                      ?.copyWith(color: context.muted),
                ),
              ),
              IconButton(
                onPressed: () => showSoon(context, 'إرفاق الصور'),
                icon: const Icon(Icons.image_outlined, color: AppColors.rose),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
