import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'mock/mock_repositories.dart';
import 'models/app_notification.dart';
import 'models/app_user.dart';
import 'models/conversation.dart';
import 'models/trending_topic.dart';
import 'repositories/repositories.dart';

// ─────────────────────────────────────────────────────────────
// نقطة التبديل الوحيدة: استبدل Mock* بتنفيذ Firebase لاحقاً.
// ─────────────────────────────────────────────────────────────
final userRepositoryProvider =
    Provider<UserRepository>((ref) => MockUserRepository());

final currentUserProvider = Provider<AppUser>(
  (ref) => ref.watch(userRepositoryProvider).currentUser,
);

final postRepositoryProvider = Provider<PostRepository>(
  (ref) => MockPostRepository(author: ref.watch(currentUserProvider)),
);

final chatRepositoryProvider =
    Provider<ChatRepository>((ref) => MockChatRepository());

final notificationRepositoryProvider =
    Provider<NotificationRepository>((ref) => MockNotificationRepository());

// ─────────────────────────────────────────────────────────────
// بيانات للقراءة فقط تستهلكها الشاشات
// ─────────────────────────────────────────────────────────────
final suggestedUsersProvider = FutureProvider<List<AppUser>>(
  (ref) => ref.watch(userRepositoryProvider).suggestedUsers(),
);

final trendingProvider = FutureProvider<List<TrendingTopic>>(
  (ref) => ref.watch(postRepositoryProvider).trendingTopics(),
);

final conversationsProvider = FutureProvider<List<Conversation>>(
  (ref) => ref.watch(chatRepositoryProvider).fetchConversations(),
);

final notificationsProvider = FutureProvider<List<AppNotification>>(
  (ref) => ref.watch(notificationRepositoryProvider).fetchNotifications(),
);
