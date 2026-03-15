import 'package:flutter/material.dart';
import '../../core/services/coach_service.dart';

// ── Immersive Coach Screen ────────────────────────────────────────────────────
// Current Q&A: large text (28px AI, 22px user)
// When new message sent → fades+shrinks into history box
// User box: Starlight gradient (#7C5CFC → #00D4C8)
// Quick replies: gradient-bordered fancy chips
// ─────────────────────────────────────────────────────────────────────────────

class ImmersiveCoachScreen extends StatefulWidget {
  const ImmersiveCoachScreen({super.key});

  @override
  State<ImmersiveCoachScreen> createState() => _ImmersiveCoachScreenState();
}

class _ImmersiveCoachScreenState extends State<ImmersiveCoachScreen>
    with TickerProviderStateMixin {
  // ── Starlight Skin palette ────────────────────────────────────────────────
  static const _bg          = Color(0xFF080B14);
  static const _surface     = Color(0xFF0F1320);
  static const _border      = Color(0xFF1E2340);
  static const _primary     = Color(0xFF7C5CFC); // Starlight purple
  static const _accent      = Color(0xFF00D4C8); // Starlight teal
  static const _textPri     = Color(0xFFF0F4FF);
  static const _textSec     = Color(0xFF8892B0);
  static const _aiBoxBg     = Color(0xFF0D1220);
  static const _aiBoxBorder = Color(0xFF1A2235);
  static const _aiText      = Color(0xFFD4D8F0);

  // ── State ─────────────────────────────────────────────────────────────────
  final _inputCtrl  = TextEditingController();
  final _scrollCtrl = ScrollController();

  final List<_Exchange> _history = [];

  String _curUser   = '';
  String _curAiMain = "Hi, I'm Hana 🌸\nHow are you feeling right now?";
  String _curAiSub  = "Tell me what's on your mind — I'm here.";
  bool   _sending   = false;

  List<QuickReply> _chips = [
    QuickReply(id: 'q1', emotion: 'happy',    label: "😊 I'm doing well"),
    QuickReply(id: 'q2', emotion: 'anxious',  label: '😰 Feeling anxious'),
    QuickReply(id: 'q3', emotion: 'stressed', label: '😤 Work stress'),
    QuickReply(id: 'q4', emotion: 'tired',    label: '😴 Exhausted'),
    QuickReply(id: 'q5', emotion: 'sad',      label: '😔 Feeling low'),
    QuickReply(id: 'q6', emotion: 'confused', label: '🤔 Not sure'),
  ];

  // Fade + scale anim for current Q&A (shrinks → history, grows ← new)
  late AnimationController _fadeCtrl;
  late Animation<double>   _fadeAnim;
  late Animation<double>   _scaleAnim;

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 450));
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeInOut);
    _scaleAnim = Tween<double>(begin: 0.93, end: 1.0)
        .animate(CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut));
    _fadeCtrl.forward();
  }

  @override
  void dispose() {
    _inputCtrl.dispose();
    _scrollCtrl.dispose();
    _fadeCtrl.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollCtrl.hasClients) return;
      _scrollCtrl.animateTo(
        _scrollCtrl.position.maxScrollExtent,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOut,
      );
    });
  }

  Future<void> _send(String text) async {
    final msg = text.trim();
    if (msg.isEmpty || _sending) return;
    _inputCtrl.clear();

    // Archive current exchange into history box
    if (_curAiMain.isNotEmpty) {
      _history.add(_Exchange(
        userMsg: _curUser,
        aiMsg: _curAiMain +
            (_curAiSub.isNotEmpty ? '\n\n$_curAiSub' : ''),
      ));
    }

    // Shrink-out animation
    await _fadeCtrl.reverse();

    setState(() {
      _curUser   = msg;
      _curAiMain = '';
      _curAiSub  = '';
      _sending   = true;
      _chips     = [];
    });

    _scrollToBottom();

    try {
      final res = await CoachService.sendMessage(msg);
      if (!mounted) return;
      final parts = _split(res.message);
      setState(() {
        _curAiMain = parts.$1;
        _curAiSub  = parts.$2;
        _chips     = res.quickReplies.isNotEmpty
            ? res.quickReplies
            : _fallback();
        _sending = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _curAiMain = "I hear you.\nLet's take a breath together.";
        _curAiSub  = "Just 2 minutes of conscious breathing can shift everything. 🌬️";
        _chips     = _fallback();
        _sending   = false;
      });
    }

    if (mounted) {
      _fadeCtrl.forward(); // Grow-in animation
      _scrollToBottom();
    }
  }

  (String, String) _split(String msg) {
    final s = msg.split(RegExp(r'(?<=[.!?\n])\s+'));
    if (s.length <= 1) return (msg, '');
    return (s.first, s.skip(1).take(2).join(' '));
  }

  List<QuickReply> _fallback() => [
        QuickReply(id: 'f1', emotion: 'breathe', label: "🌬️ Let's breathe"),
        QuickReply(id: 'f2', emotion: 'worse',   label: '😰 Feeling worse'),
        QuickReply(id: 'f3', emotion: 'help',    label: '❓ What should I do?'),
        QuickReply(id: 'f4', emotion: 'reflect', label: '🪞 Reflect on today'),
      ];

  // ── Build ─────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Column(
          children: [
            _topBar(),
            Expanded(
              child: LayoutBuilder(builder: (ctx, constraints) {
                final curHeight = constraints.maxHeight * 0.70;
                return Stack(children: [
                  ListView(
                    controller: _scrollCtrl,
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                    children: [
                      ..._history.map(_historyBlock),
                      if (_history.isNotEmpty) _nowDivider(),
                      SizedBox(height: curHeight, child: _currentBlock()),
                    ],
                  ),
                  // Top fade — hints scrollable history
                  if (_history.isNotEmpty)
                    Positioned(
                      top: 0, left: 0, right: 0,
                      child: IgnorePointer(
                        child: Container(
                          height: 56,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [_bg, _bg.withOpacity(0)],
                            ),
                          ),
                        ),
                      ),
                    ),
                ]);
              }),
            ),
            _quickReplies(),
            _inputBar(),
          ],
        ),
      ),
    );
  }

  // ── Top bar ───────────────────────────────────────────────────────────────
  Widget _topBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 16, 4),
      child: Row(children: [
        IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, color: _textPri, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
        Container(
          width: 36, height: 36,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [_primary, _accent],
              begin: Alignment.topLeft, end: Alignment.bottomRight,
            ),
            shape: BoxShape.circle,
          ),
          child: const Center(child: Text('🌸', style: TextStyle(fontSize: 18))),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Hana',
                style: TextStyle(color: _textPri, fontSize: 16, fontWeight: FontWeight.w700)),
            Row(children: [
              Container(
                width: 6, height: 6,
                decoration: const BoxDecoration(
                    color: Color(0xFF4ADE80), shape: BoxShape.circle)),
              const SizedBox(width: 4),
              const Text('AI Coach · Online',
                  style: TextStyle(color: _textSec, fontSize: 11)),
            ]),
          ]),
        ),
        IconButton(
            icon: const Icon(Icons.more_vert_rounded, color: _textSec),
            onPressed: () {}),
      ]),
    );
  }

  // ── "Now" divider ─────────────────────────────────────────────────────────
  Widget _nowDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(children: [
        const Expanded(child: Divider(color: Color(0xFF141A2E))),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text('Now',
              style: TextStyle(
                  color: _primary.withOpacity(0.5),
                  fontSize: 11, fontWeight: FontWeight.w600)),
        ),
        const Expanded(child: Divider(color: Color(0xFF141A2E))),
      ]),
    );
  }

  // ── History block (archived exchange) ─────────────────────────────────────
  Widget _historyBlock(_Exchange ex) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(children: [
        // User box — Starlight gradient, indented left
        if (ex.userMsg.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 32, bottom: 8),
            child: _userBox(ex.userMsg),
          ),
        // AI box — dark
        _aiBox(ex.aiMsg),
      ]),
    );
  }

  Widget _userBox(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [_primary, _accent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(6),
          topRight: Radius.circular(16),
          bottomLeft: Radius.circular(16),
          bottomRight: Radius.circular(16),
        ),
        boxShadow: [
          BoxShadow(
            color: _primary.withOpacity(0.22),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('You',
            style: TextStyle(
                color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        Text(text,
            style: const TextStyle(
                color: Colors.white, fontSize: 14, height: 1.5)),
      ]),
    );
  }

  Widget _aiBox(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
      decoration: BoxDecoration(
        color: _aiBoxBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _aiBoxBorder),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(
            width: 18, height: 18,
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [_primary, _accent]),
              shape: BoxShape.circle,
            ),
            child: const Center(
                child: Text('🌸', style: TextStyle(fontSize: 10))),
          ),
          const SizedBox(width: 6),
          const Text('Hana',
              style: TextStyle(
                  color: _primary, fontSize: 11, fontWeight: FontWeight.w700)),
        ]),
        const SizedBox(height: 4),
        Text(text,
            style: const TextStyle(
                color: _aiText, fontSize: 14, height: 1.5)),
      ]),
    );
  }

  // ── Current Q&A — large, animated ─────────────────────────────────────────
  Widget _currentBlock() {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: FadeTransition(
        opacity: _fadeAnim,
        child: ScaleTransition(
          scale: _scaleAnim,
          alignment: Alignment.topCenter,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── User question (large) ──────────────────────────────────
              if (_curUser.isNotEmpty) ...[
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                        colors: [_primary, _accent]),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text('You',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w700)),
                ),
                const SizedBox(height: 12),
                Text(
                  _curUser,
                  style: const TextStyle(
                    color: _accent, // teal highlight for user's words
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                    letterSpacing: -0.2,
                  ),
                ),
                const SizedBox(height: 28),
              ],

              // ── Hana response (large) ──────────────────────────────────
              if (_sending)
                Center(
                  child: Padding(
                    padding: EdgeInsets.only(
                        top: _curUser.isEmpty ? 56 : 8),
                    child: Column(children: [
                      _ThreeDots(),
                      const SizedBox(height: 14),
                      const Text('Hana is thinking...',
                          style: TextStyle(color: _textSec, fontSize: 14)),
                    ]),
                  ),
                )
              else ...[
                Row(children: [
                  Container(
                    width: 24, height: 24,
                    decoration: const BoxDecoration(
                      gradient:
                          LinearGradient(colors: [_primary, _accent]),
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                        child:
                            Text('🌸', style: TextStyle(fontSize: 13))),
                  ),
                  const SizedBox(width: 8),
                  const Text('Hana',
                      style: TextStyle(
                          color: _primary,
                          fontSize: 13,
                          fontWeight: FontWeight.w700)),
                ]),
                const SizedBox(height: 16),
                Text(
                  _curAiMain,
                  style: const TextStyle(
                    color: _textPri,
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    height: 1.32,
                    letterSpacing: -0.4,
                  ),
                ),
                if (_curAiSub.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  Text(_curAiSub,
                      style: const TextStyle(
                          color: _textSec, fontSize: 16, height: 1.55)),
                ],
                const SizedBox(height: 24),
                // Starlight gradient dots
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (i) => Container(
                    width: i == 1 ? 22 : 6,
                    height: 4,
                    margin:
                        const EdgeInsets.symmetric(horizontal: 2),
                    decoration: BoxDecoration(
                      gradient: i == 1
                          ? const LinearGradient(
                              colors: [_primary, _accent])
                          : null,
                      color: i == 1 ? null : _border,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  )),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  // ── Quick replies — fancy gradient-bordered chips ─────────────────────────
  Widget _quickReplies() {
    if (_chips.isEmpty) return const SizedBox.shrink();
    final shown = _chips.take(4).toList();
    return Container(
      color: _bg,
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShaderMask(
            shaderCallback: (r) =>
                const LinearGradient(colors: [_primary, _accent])
                    .createShader(r),
            child: const Text('QUICK REPLY',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2)),
          ),
          const SizedBox(height: 8),
          _chipRow(shown, 0),
          if (shown.length > 2) ...[
            const SizedBox(height: 8),
            _chipRow(shown, 2),
          ],
        ],
      ),
    );
  }

  Widget _chipRow(List<QuickReply> list, int offset) {
    return Row(children: [
      _chip(list[offset]),
      const SizedBox(width: 8),
      list.length > offset + 1 ? _chip(list[offset + 1]) : const Spacer(),
    ]);
  }

  Widget _chip(QuickReply qr) {
    return Expanded(
      child: GestureDetector(
        onTap: () => _send(qr.label),
        child: Container(
          // Gradient border via 1.5px outer container
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [_primary, _accent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: _primary.withOpacity(0.18),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          padding: const EdgeInsets.all(1.5),
          child: Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
            decoration: BoxDecoration(
              color: const Color(0xFF10132A),
              borderRadius: BorderRadius.circular(12.5),
            ),
            child: Text(
              qr.label,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xFFD4CAFF),
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ── Input bar ─────────────────────────────────────────────────────────────
  Widget _inputBar() {
    return Container(
      padding: EdgeInsets.only(
        left: 16, right: 16, top: 12,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      decoration:
          const BoxDecoration(color: _surface, border: Border(top: BorderSide(color: _border))),
      child: Row(children: [
        Expanded(
          child: TextField(
            controller: _inputCtrl,
            style: const TextStyle(color: _textPri, fontSize: 15),
            maxLines: null,
            textInputAction: TextInputAction.send,
            onSubmitted: _send,
            decoration: InputDecoration(
              hintText: 'Talk to Hana...',
              hintStyle:
                  const TextStyle(color: Color(0xFF2E3350), fontSize: 15),
              filled: true, fillColor: _bg,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: _border)),
              enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: _border)),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: _primary, width: 1.5)),
            ),
          ),
        ),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: () => _send(_inputCtrl.text),
          child: Container(
            width: 46, height: 46,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [_primary, _accent],
                begin: Alignment.topLeft, end: Alignment.bottomRight,
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: _primary.withOpacity(0.4),
                  blurRadius: 12, offset: const Offset(0, 4),
                )
              ],
            ),
            child: const Icon(Icons.arrow_upward_rounded,
                color: Colors.white, size: 22),
          ),
        ),
      ]),
    );
  }
}

// ─── Data ─────────────────────────────────────────────────────────────────────

class _Exchange {
  final String userMsg;
  final String aiMsg;
  const _Exchange({required this.userMsg, required this.aiMsg});
}

// ─── Animated 3-dot loading indicator ────────────────────────────────────────

class _ThreeDots extends StatefulWidget {
  @override
  State<_ThreeDots> createState() => _ThreeDotsState();
}

class _ThreeDotsState extends State<_ThreeDots> with TickerProviderStateMixin {
  late List<AnimationController> _ctrls;
  late List<Animation<double>> _anims;
  static const _colors = [Color(0xFF7C5CFC), Color(0xFF9B8DFF), Color(0xFF00D4C8)];

  @override
  void initState() {
    super.initState();
    _ctrls = List.generate(3, (i) => AnimationController(
        vsync: this, duration: const Duration(milliseconds: 700)));
    _anims = _ctrls
        .map((c) => Tween<double>(begin: 0.2, end: 1.0)
            .animate(CurvedAnimation(parent: c, curve: Curves.easeInOut)))
        .toList();
    for (var i = 0; i < 3; i++) {
      Future.delayed(Duration(milliseconds: i * 160), () {
        if (mounted) _ctrls[i].repeat(reverse: true);
      });
    }
  }

  @override
  void dispose() {
    for (final c in _ctrls) c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (i) => FadeTransition(
        opacity: _anims[i],
        child: Container(
          width: 9, height: 9,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: _colors[i], shape: BoxShape.circle,
          ),
        ),
      )),
    );
  }
}
