import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/theme_x.dart';
import '../../../../core/utils/arabic_numbers.dart';
import '../../../../core/utils/time_ago.dart';
import '../../../../core/utils/ui.dart';
import '../../../../core/widgets/user_avatar.dart';
import '../../../../data/models/post.dart';

class PostCard extends StatelessWidget {
  const PostCard({super.key, required this.post, required this.onLike});

  final Post post;
  final VoidCallback onLike;

  @override
  Widget build(BuildContext context) {
    final text = context.textStyles;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.fromLTRB(16, 14, 12, 6),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: context.hairline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              UserAvatar(user: post.author),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post.author.name,
                      style: text.titleSmall
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    Row(
                      children: [
                        Text(
                          '@${post.author.handle}',
                          textDirection: TextDirection.ltr,
                          style: text.labelSmall?.copyWith(color: context.muted),
                        ),
                        Text(
                          '  •  ${timeAgoAr(post.createdAt)}',
                          style: text.labelSmall?.copyWith(color: context.muted),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => showSoon(context, 'خيارات المنشور'),
                icon: Icon(Icons.more_horiz_rounded, color: context.muted),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 4),
            child: Text(post.text, style: text.bodyLarge?.copyWith(height: 1.8)),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _ActionButton(
                onTap: onLike,
                count: post.likes,
                color: post.isLiked ? AppColors.rose : context.muted,
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  transitionBuilder: (child, anim) =>
                      ScaleTransition(scale: anim, child: child),
                  child: Icon(
                    post.isLiked
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    key: ValueKey(post.isLiked),
                    size: 22,
                    color: post.isLiked ? AppColors.rose : context.muted,
                  ),
                ),
              ),
              _ActionButton(
                onTap: () => showSoon(context, 'التعليقات'),
                count: post.comments,
                color: context.muted,
                icon: Icon(Icons.mode_comment_outlined,
                    size: 21, color: context.muted),
              ),
              _ActionButton(
                onTap: () => showSoon(context, 'المشاركة'),
                color: context.muted,
                icon: Icon(Icons.ios_share_rounded,
                    size: 21, color: context.muted),
              ),
              const Spacer(),
              IconButton(
                onPressed: () => showSoon(context, 'الحفظ'),
                icon: Icon(Icons.bookmark_border_rounded, color: context.muted),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.onTap,
    required this.color,
    this.count,
  });

  final Widget icon;
  final VoidCallback onTap;
  final Color color;
  final int? count;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            icon,
            if (count != null) ...[
              const SizedBox(width: 6),
              Text(
                compactCount(count!),
                style: context.textStyles.labelMedium?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
