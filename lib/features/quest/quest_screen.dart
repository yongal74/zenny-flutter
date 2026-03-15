import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';

class QuestScreen extends ConsumerWidget {
  const QuestScreen({super.key});

  static final _quests = [
    _QD(id: '1', icon: '😊', title: 'Check in your emotions', desc: 'Completed ✓', coins: 30, exp: 20, done: true),
    _QD(id: '2', icon: '🌬️', title: 'Complete a breathing session', desc: '0 / 1 completed', coins: 50, exp: 30, done: false),
    _QD(id: '3', icon: '💬', title: 'Talk to your AI Coach', desc: '0 / 1 completed', coins: 30, exp: 20, done: false),
    _QD(id: '4', icon: '🍃', title: 'Feed Hana 🐾', desc: '0 / 1 completed', coins: 20, exp: 10, done: false),
    _QD(id: '5', icon: '🧘', title: 'Meditate for 10 minutes', desc: '0 / 1 completed', coins: 80, exp: 60, done: false),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final done = _quests.where((q) => q.done).length;
    final total = _quests.length;
    final pct = done / total;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Daily Quests', style: TextStyle(color: AppColors.textPrimary, fontSize: 28, fontWeight: FontWeight.w700)),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: AppColors.primary.withOpacity(0.3)),
                          ),
                          child: Text(
                            '$done/$total done',
                            style: const TextStyle(color: AppColors.primary, fontSize: 13, fontWeight: FontWeight.w700),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Progress
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Today's Progress", style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: pct,
                            backgroundColor: AppColors.surface2,
                            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.success),
                            minHeight: 8,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    ..._quests.map((q) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: _QuestCard(quest: q),
                        )),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QD {
  final String id, icon, title, desc;
  final int coins, exp;
  final bool done;
  const _QD({required this.id, required this.icon, required this.title, required this.desc, required this.coins, required this.exp, required this.done});
}

class _QuestCard extends StatelessWidget {
  final _QD quest;
  const _QuestCard({required this.quest});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: quest.done ? AppColors.success.withOpacity(0.2) : AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: quest.done ? AppColors.success.withOpacity(0.15) : AppColors.surface3,
              shape: BoxShape.circle,
              border: Border.all(
                color: quest.done ? AppColors.success.withOpacity(0.4) : AppColors.border,
              ),
            ),
            child: quest.done
                ? const Icon(Icons.check_rounded, color: AppColors.success, size: 20)
                : Center(child: Text(quest.icon, style: const TextStyle(fontSize: 20))),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  quest.title,
                  style: TextStyle(
                    color: quest.done ? AppColors.textTertiary : AppColors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    decoration: quest.done ? TextDecoration.lineThrough : null,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  quest.done ? 'Completed ✓' : quest.desc,
                  style: TextStyle(
                    color: quest.done ? AppColors.success : AppColors.textTertiary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          if (!quest.done) ...[
            const SizedBox(width: 8),
            Row(
              children: [
                Text('+${quest.coins}🪙', style: const TextStyle(color: AppColors.textTertiary, fontSize: 11)),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text('Start', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
