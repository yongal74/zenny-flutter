import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../core/services/coach_service.dart';

class CoachScreen extends ConsumerStatefulWidget {
  const CoachScreen({super.key});

  @override
  ConsumerState<CoachScreen> createState() => _CoachScreenState();
}

class _CoachScreenState extends ConsumerState<CoachScreen> {
  final _messages = <_Msg>[
    const _Msg(
      role: 'assistant',
      content: "Hi, I'm Hana 🌸 — your AI wellness guide.\n\nHow are you feeling right now?",
    ),
  ];
  final _controller = TextEditingController();
  final _historyScrollController = ScrollController();
  bool _sending = false;
  List<QuickReply> _quickReplies = [
    QuickReply(id: 'q1', emotion: 'happy',    label: '😊 Happy'),
    QuickReply(id: 'q2', emotion: 'anxious',  label: '😰 Anxious'),
    QuickReply(id: 'q3', emotion: 'stressed', label: '😤 Stressed'),
    QuickReply(id: 'q4', emotion: 'tired',    label: '😴 Tired'),
    QuickReply(id: 'q5', emotion: 'sad',      label: '😔 Sad'),
    QuickReply(id: 'q6', emotion: 'confused', label: '🤔 Not sure'),
  ];

  static const _bg       = Color(0xFF0A0818);
  static const _surface  = Color(0xFF141228);
  static const _aiBorder = Color(0xFF2D2650);
  static const _primary  = Color(0xFF7B4FFF);

  // ── Starlight Skin gradient (matches shop_screen) ───────────────────────
  static const _starlight1 = Color(0xFF3D1F8F);
  static const _starlight2 = Color(0xFF1A3A5C);

  List<_Msg> get _history =>
      _messages.length > 1 ? _messages.sublist(0, _messages.length - 1) : [];

  _Msg? get _currentMsg => _messages.isNotEmpty ? _messages.last : null;

  @override
  void dispose() {
    _controller.dispose();
    _historyScrollController.dispose();
    super.dispose();
  }

  void _scrollHistoryToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_historyScrollController.hasClients) {
        _historyScrollController.animateTo(
          _historyScrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _send(String text) async {
    final userText = text.trim();
    if (userText.isEmpty) return;

    setState(() {
      _messages.add(_Msg(role: 'user', content: userText));
      _sending = true;
      _quickReplies = [];
    });
    _controller.clear();
    _scrollHistoryToBottom();

    try {
      final res = await CoachService.sendMessage(userText);
      if (!mounted) return;
      setState(() {
        _messages.add(_Msg(role: 'assistant', content: res.message));
        _quickReplies = res.quickReplies;
        _sending = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _messages.add(const _Msg(
          role: 'assistant',
          content:
              "I hear you. Let me guide you through something meaningful.\n\nJust 2 minutes of conscious breathing activates your parasympathetic nervous system — shifting your brain from stress to calm. Shall we try it? 🌬️",
        ));
        _sending = false;
      });
    }
    _scrollHistoryToBottom();
  }

  @override
  Widget build(BuildContext context) {
    final current = _currentMsg;
    return Scaffold(
      backgroundColor: _bg,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          // ── History peek zone (scrollable, max 170px) ───────────────────
          if (_history.isNotEmpty)
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 170),
              child: _buildHistoryList(),
            ),
          if (_history.isNotEmpty)
            Container(
              height: 1,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    _aiBorder.withValues(alpha: 0),
                    _aiBorder,
                    _aiBorder.withValues(alpha: 0),
                  ],
                ),
              ),
            ),

          // ── Current message (large, fills rest) ─────────────────────────
          Expanded(
            child: _sending
                ? _buildTypingState()
                : current != null
                    ? _buildCurrentMessage(current)
                    : const SizedBox.shrink(),
          ),

          // ── Quick replies (fixed) ────────────────────────────────────────
          if (_quickReplies.isNotEmpty) _buildQuickReplies(),

          // ── Input bar (fixed) ────────────────────────────────────────────
          _buildInput(),
        ],
      ),
    );
  }

  // ── History list ──────────────────────────────────────────────────────────

  Widget _buildHistoryList() {
    return ListView.builder(
      controller: _historyScrollController,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      itemCount: _history.length,
      itemBuilder: (_, i) => _HistoryBox(
        msg: _history[i],
        starlight1: _starlight1,
        starlight2: _starlight2,
      ),
    );
  }

  // ── Current message (large display, animated) ────────────────────────────

  Widget _buildCurrentMessage(_Msg msg) {
    final isUser = msg.role == 'user';
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 280),
      child: SingleChildScrollView(
        key: ValueKey(msg.content),
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Speaker label
            Row(
              children: [
                if (!isUser)
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF9B6FFF), Color(0xFF5A3FC0)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: _primary.withValues(alpha: 0.35),
                          blurRadius: 12,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Text('🌸', style: TextStyle(fontSize: 17)),
                    ),
                  ),
                if (!isUser) const SizedBox(width: 10),
                Text(
                  isUser ? 'You' : 'Hana',
                  style: TextStyle(
                    color: isUser ? const Color(0xFFA89FCC) : _primary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.6,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // Large message text
            Text(
              msg.content,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                height: 1.65,
                letterSpacing: 0.15,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Typing indicator ──────────────────────────────────────────────────────

  Widget _buildTypingState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('🌸', style: TextStyle(fontSize: 36)),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _AnimatedDot(delay: 0),
              const SizedBox(width: 7),
              _AnimatedDot(delay: 160),
              const SizedBox(width: 7),
              _AnimatedDot(delay: 320),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            'Hana is thinking…',
            style: TextStyle(color: Color(0xFF6B5A99), fontSize: 13),
          ),
        ],
      ),
    );
  }

  // ── AppBar ────────────────────────────────────────────────────────────────

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: _surface,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_rounded, color: Colors.white, size: 20),
        onPressed: () => Navigator.of(context).pop(),
      ),
      title: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF9B6FFF), Color(0xFF5A3FC0)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: _primary.withValues(alpha: 0.35),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: const Center(child: Text('🌸', style: TextStyle(fontSize: 18))),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Hana',
                style: TextStyle(
                    color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700),
              ),
              Row(
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                        color: Color(0xFF4ADE80), shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    'AI Wellness Coach',
                    style: TextStyle(color: Color(0xFF8892B0), fontSize: 11),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 1, color: _aiBorder),
      ),
    );
  }

  // ── Quick replies ─────────────────────────────────────────────────────────

  Widget _buildQuickReplies() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
      decoration: BoxDecoration(
        color: _surface,
        border: Border(top: BorderSide(color: _aiBorder, width: 1)),
      ),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: _quickReplies
            .map((qr) => GestureDetector(
                  onTap: () => _send(qr.label),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1C1535),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: _aiBorder),
                    ),
                    child: Text(
                      qr.label,
                      style: const TextStyle(color: Color(0xFFC5B8E8), fontSize: 13),
                    ),
                  ),
                ))
            .toList(),
      ),
    );
  }

  // ── Input bar ─────────────────────────────────────────────────────────────

  Widget _buildInput() {
    return Container(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 12,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      decoration: BoxDecoration(
        color: _surface,
        border: Border(top: BorderSide(color: _aiBorder, width: 1)),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              style: const TextStyle(color: Colors.white, fontSize: 15),
              maxLines: null,
              textInputAction: TextInputAction.send,
              onSubmitted: _send,
              decoration: InputDecoration(
                hintText: 'Talk to Hana...',
                hintStyle: const TextStyle(color: Color(0xFF4A4070), fontSize: 15),
                filled: true,
                fillColor: const Color(0xFF141228),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: _aiBorder),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: _aiBorder),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide(color: _primary.withValues(alpha: 0.6)),
                ),
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () => _send(_controller.text),
            child: Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF9B6FFF), Color(0xFF5A3FC0)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: _primary.withValues(alpha: 0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(Icons.arrow_upward_rounded, color: Colors.white, size: 22),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Data model
// ─────────────────────────────────────────────────────────────────────────────

class _Msg {
  final String role;
  final String content;
  const _Msg({required this.role, required this.content});
}

// ─────────────────────────────────────────────────────────────────────────────
// History Box — compact, left-aligned, user indented 2 levels (32px)
// ─────────────────────────────────────────────────────────────────────────────

class _HistoryBox extends StatelessWidget {
  final _Msg msg;
  final Color starlight1;
  final Color starlight2;

  const _HistoryBox({
    required this.msg,
    required this.starlight1,
    required this.starlight2,
  });

  static const _aiBg     = Color(0xFF1C1535);
  static const _aiBorder = Color(0xFF2D2650);

  @override
  Widget build(BuildContext context) {
    final isUser = msg.role == 'user';
    const double indent = 32.0; // 2 indent levels

    return Padding(
      padding: EdgeInsets.only(left: isUser ? indent : 0, bottom: 5),
      child: Container(
        decoration: BoxDecoration(
          gradient: isUser
              ? LinearGradient(
                  colors: [starlight1, starlight2],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                )
              : null,
          color: isUser ? null : _aiBg,
          borderRadius: BorderRadius.circular(10),
          border: isUser ? null : Border.all(color: _aiBorder, width: 1),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isUser) ...[
              const Text('🌸', style: TextStyle(fontSize: 10)),
              const SizedBox(width: 6),
            ],
            Flexible(
              child: Text(
                msg.content,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xFFBBB0D8),
                  fontSize: 12,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Animated typing dot
// ─────────────────────────────────────────────────────────────────────────────

class _AnimatedDot extends StatefulWidget {
  final int delay;
  const _AnimatedDot({required this.delay});

  @override
  State<_AnimatedDot> createState() => _AnimatedDotState();
}

class _AnimatedDotState extends State<_AnimatedDot>
    with SingleTickerProviderStateMixin {
  late AnimationController _c;
  late Animation<double> _a;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 700));
    _a = Tween<double>(begin: 0.2, end: 1.0)
        .animate(CurvedAnimation(parent: _c, curve: Curves.easeInOut));
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _c.repeat(reverse: true);
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
        opacity: _a,
        child: Container(
          width: 10,
          height: 10,
          decoration: const BoxDecoration(
              color: Color(0xFF9B6FFF), shape: BoxShape.circle),
        ),
      );
}
