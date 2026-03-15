import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/theme/app_colors.dart';
import '../../core/services/notification_service.dart';
import '../../shared/widgets/character_display.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                    const Text('Profile', style: TextStyle(color: AppColors.textPrimary, fontSize: 28, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 24),
                    Center(
                      child: Column(
                        children: [
                          const CharacterDisplay(type: 'hana', level: 1, hunger: 80, size: 160),
                          const SizedBox(height: 12),
                          const Text('Hana', style: TextStyle(color: AppColors.textPrimary, fontSize: 22, fontWeight: FontWeight.w700)),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.success.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: AppColors.success.withOpacity(0.3)),
                            ),
                            child: const Text('😊 Happy & Calm', style: TextStyle(color: AppColors.success, fontSize: 13)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),
                    _buildStats(),
                    const SizedBox(height: 24),
                    _buildSettings(),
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

  Widget _buildStats() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: const [
          _StatItem(value: '7', label: 'Day Streak'),
          _Divider(),
          _StatItem(value: '24', label: 'Sessions'),
          _Divider(),
          _StatItem(value: '1,240', label: 'Zen Coins'),
        ],
      ),
    );
  }

  Widget _buildSettings() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Settings', style: TextStyle(color: AppColors.textPrimary, fontSize: 17, fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        const _NotificationTile(),
        _SettingTile(icon: Icons.language_rounded, label: 'Language'),
        _SettingTile(icon: Icons.privacy_tip_rounded, label: 'Privacy'),
        _SettingTile(icon: Icons.help_rounded, label: 'Help & Support'),
      ],
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: const TextStyle(color: AppColors.primary, fontSize: 22, fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
      ],
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 36, color: AppColors.border);
  }
}

// ─── Notification Toggle Tile ─────────────────────────────────────────────────

class _NotificationTile extends StatefulWidget {
  const _NotificationTile();
  @override
  State<_NotificationTile> createState() => _NotificationTileState();
}

class _NotificationTileState extends State<_NotificationTile> {
  bool _enabled = false;
  static const _key = 'notifications_enabled';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _enabled = prefs.getBool(_key) ?? false);
  }

  Future<void> _toggle(bool val) async {
    final granted = val ? await NotificationService.requestPermission() : true;
    if (!granted) return;

    setState(() => _enabled = val);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, val);
    await NotificationService.setEnabled(val);

    if (mounted && val) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('🔔 Notifications enabled!\nYou\'ll be reminded at 8am, 3pm & 8pm daily'),
          backgroundColor: AppColors.primary,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: _enabled ? AppColors.primary.withOpacity(0.08) : AppColors.surface2,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _enabled ? AppColors.primary.withOpacity(0.35) : AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.notifications_rounded,
                color: _enabled ? AppColors.primary : AppColors.textSecondary, size: 20),
              const SizedBox(width: 12),
              const Expanded(
                child: Text('Notifications', style: TextStyle(color: AppColors.textPrimary, fontSize: 15)),
              ),
              Switch(
                value: _enabled,
                onChanged: _toggle,
                activeColor: AppColors.primary,
              ),
            ],
          ),
          if (_enabled) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: const [
                _TimeChip(label: '🌅 8:00 AM'),
                _TimeChip(label: '☀️ 3:00 PM'),
                _TimeChip(label: '🌙 8:00 PM'),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _TimeChip extends StatelessWidget {
  final String label;
  const _TimeChip({required this.label});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
      ),
      child: Text(label, style: const TextStyle(color: AppColors.primary, fontSize: 11, fontWeight: FontWeight.w600)),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────

class _SettingTile extends StatelessWidget {
  final IconData icon;
  final String label;
  const _SettingTile({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.textSecondary, size: 20),
          const SizedBox(width: 12),
          Text(label, style: const TextStyle(color: AppColors.textPrimary, fontSize: 15)),
          const Spacer(),
          const Icon(Icons.chevron_right_rounded, color: AppColors.textTertiary, size: 20),
        ],
      ),
    );
  }
}
