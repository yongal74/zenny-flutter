import 'dart:async';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/theme/app_colors.dart';
import '../../core/models/meditation_track.dart';
import '../../core/services/api_client.dart';

// ─── ElevenLabs voice-guide script IDs per track type ────────────────────────
String _voiceGuideId(String type) {
  switch (type) {
    case 'breathing':  return 'en-breath-box-01';
    case 'nature':     return 'en-nature-ocean-01';
    case 'bodyscan':   return 'en-body-scan-01';
    case 'guided':
    default:           return 'en-guided-zen-01';
  }
}

const _apiBase = 'https://zenny-app-production.up.railway.app/api';

// ─────────────────────────────────────────────────────────────────────────────

class MeditationPlayerScreen extends StatefulWidget {
  final MeditationTrack track;
  const MeditationPlayerScreen({super.key, required this.track});

  @override
  State<MeditationPlayerScreen> createState() =>
      _MeditationPlayerScreenState();
}

class _MeditationPlayerScreenState extends State<MeditationPlayerScreen>
    with SingleTickerProviderStateMixin {
  // ── Audio players ────────────────────────────────────────────────────────
  final _bgPlayer    = AudioPlayer(); // background ambient loop
  final _voicePlayer = AudioPlayer(); // ElevenLabs voice guide (one-shot)

  // ── State ────────────────────────────────────────────────────────────────
  bool _bgLoading      = true;
  bool _bgPlaying      = false;
  bool _bgError        = false;   // true when music URL load failed
  bool _voiceLoading   = false;
  bool _voicePlaying   = false;
  bool _voiceEnabled   = false;
  bool _voiceReady     = false;
  String? _voiceError;

  Duration _bgPosition  = Duration.zero;
  Duration _bgDuration  = Duration.zero;
  double _bgVolume      = 0.65;
  double _voiceVolume   = 0.90;

  late AnimationController _breatheAnim;
  final List<StreamSubscription> _subs = [];

  @override
  void initState() {
    super.initState();
    _breatheAnim = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
    _initBgPlayer();
  }

  // ── Background music ─────────────────────────────────────────────────────

  Future<void> _initBgPlayer() async {
    try {
      await _bgPlayer.setLoopMode(LoopMode.one);
      await _bgPlayer.setVolume(_bgVolume);

      // Use API proxy so CORS headers are present for web
      // (archive.org CDN lacks Access-Control-Allow-Origin)
      await _bgPlayer.setUrl('$_apiBase/audio/music/${widget.track.id}');

      _subs.addAll([
        _bgPlayer.durationStream.listen(
            (d) { if (mounted) setState(() => _bgDuration = d ?? Duration.zero); }),
        _bgPlayer.positionStream.listen(
            (p) { if (mounted) setState(() => _bgPosition = p); }),
        _bgPlayer.playingStream.listen(
            (p) { if (mounted) setState(() => _bgPlaying = p); }),
      ]);

      if (mounted) setState(() { _bgLoading = false; _bgError = false; });
    } catch (e) {
      debugPrint('[Player] bg music load error: $e');
      if (mounted) setState(() { _bgLoading = false; _bgError = true; });
    }
  }

  // ── ElevenLabs voice guide ────────────────────────────────────────────────

  Future<void> _loadVoiceGuide() async {
    if (_voiceReady || _voiceLoading) return;
    setState(() { _voiceLoading = true; _voiceError = null; });

    try {
      final guideId = _voiceGuideId(widget.track.type);
      final url = '$_apiBase/audio/stream/$guideId';

      await _voicePlayer.setVolume(_voiceVolume);
      await _voicePlayer.setAudioSource(
        AudioSource.uri(Uri.parse(url)),
      );

      _subs.addAll([
        _voicePlayer.playingStream.listen(
            (p) { if (mounted) setState(() => _voicePlaying = p); }),
        _voicePlayer.playerStateStream.listen((s) {
          if (s.processingState == ProcessingState.completed) {
            if (mounted) setState(() => _voicePlaying = false);
          }
        }),
      ]);

      if (mounted) setState(() { _voiceLoading = false; _voiceReady = true; });
    } catch (e) {
      if (mounted) setState(() {
        _voiceLoading = false;
        _voiceError = 'Voice guide unavailable';
      });
    }
  }

  Future<void> _toggleVoice() async {
    if (!_voiceEnabled) {
      // Turn on
      setState(() => _voiceEnabled = true);
      await _loadVoiceGuide();
      if (_voiceReady && !_voicePlaying) {
        await _voicePlayer.seek(Duration.zero);
        await _voicePlayer.play();
      }
    } else {
      // Turn off
      await _voicePlayer.pause();
      setState(() => _voiceEnabled = false);
    }
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  String _fmt(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  void dispose() {
    _breatheAnim.dispose();
    for (final s in _subs) s.cancel();
    _bgPlayer.dispose();
    _voicePlayer.dispose();
    super.dispose();
  }

  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background image
          if (widget.track.imageUrl.isNotEmpty)
            CachedNetworkImage(
              imageUrl: widget.track.imageUrl,
              fit: BoxFit.cover,
              placeholder: (_, __) => Container(color: AppColors.surface),
              errorWidget: (_, __, ___) => Container(color: AppColors.surface),
            ),

          // Dark gradient overlay
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xBB080B14), Color(0xFF080B14)],
                stops: [0.0, 0.5],
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                _buildTopBar(),
                const Spacer(),
                _buildBreathingCircle(),
                const SizedBox(height: 36),
                _buildTitleSection(),
                const SizedBox(height: 28),
                _buildProgressBar(),
                const SizedBox(height: 20),
                _buildControls(),
                const SizedBox(height: 24),
                _buildVoiceGuideRow(),
                _buildVolumeRow(),
                const SizedBox(height: 36),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 16, 0),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back_ios_rounded, color: Colors.white),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              widget.track.typeLabel,
              style: const TextStyle(
                  color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBreathingCircle() {
    return AnimatedBuilder(
      animation: _breatheAnim,
      builder: (_, __) {
        final scale = 0.85 + 0.15 * _breatheAnim.value;
        return Transform.scale(
          scale: scale,
          child: Container(
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.primary.withOpacity(0.25),
                  AppColors.accent.withOpacity(0.1),
                  Colors.transparent,
                ],
              ),
              border: Border.all(
                color: AppColors.primary.withOpacity(0.3),
                width: 1.5,
              ),
            ),
            child: Center(
              child: _bgLoading
                  ? const CircularProgressIndicator(color: AppColors.primary)
                  : GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () async {
                        try {
                          if (_bgError) {
                            // Retry loading
                            setState(() { _bgLoading = true; _bgError = false; });
                            await _initBgPlayer();
                            return;
                          }
                          if (_bgPlaying) {
                            await _bgPlayer.pause();
                            if (_voicePlaying) await _voicePlayer.pause();
                          } else {
                            await _bgPlayer.play();
                            if (_voiceEnabled && _voiceReady) await _voicePlayer.play();
                          }
                        } catch (e) {
                          debugPrint('[Player] play/pause error: $e');
                        }
                      },
                      child: Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withOpacity(0.5),
                              blurRadius: 20,
                              spreadRadius: 4,
                            ),
                          ],
                        ),
                        child: Icon(
                          _bgError
                              ? Icons.refresh_rounded
                              : _bgPlaying
                                  ? Icons.pause_rounded
                                  : Icons.play_arrow_rounded,
                          color: Colors.white,
                          size: 36,
                        ),
                      ),
                    ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTitleSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        children: [
          Text(
            widget.track.title,
            style: const TextStyle(
                color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            widget.track.subtitle,
            style: const TextStyle(color: Color(0xCCFFFFFF), fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        children: [
          SliderTheme(
            data: SliderThemeData(
              trackHeight: 4,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
              activeTrackColor: AppColors.primary,
              inactiveTrackColor: Colors.white.withOpacity(0.2),
              thumbColor: Colors.white,
              overlayColor: AppColors.primary.withOpacity(0.2),
            ),
            child: Slider(
              value: _bgDuration.inSeconds > 0
                  ? _bgPosition.inSeconds
                      .clamp(0, _bgDuration.inSeconds)
                      .toDouble()
                  : 0,
              max: _bgDuration.inSeconds.toDouble().clamp(1, double.infinity),
              onChanged: (v) =>
                  _bgPlayer.seek(Duration(seconds: v.toInt())),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(_fmt(_bgPosition),
                    style: const TextStyle(
                        color: Color(0xCCFFFFFF), fontSize: 12)),
                Text(_fmt(_bgDuration),
                    style: const TextStyle(
                        color: Color(0xCCFFFFFF), fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _CtrlBtn(
          icon: Icons.replay_10_rounded,
          onTap: () =>
              _bgPlayer.seek(Duration(seconds: _bgPosition.inSeconds - 10)),
        ),
        const SizedBox(width: 24),
        _CtrlBtn(
          icon: Icons.forward_10_rounded,
          onTap: () =>
              _bgPlayer.seek(Duration(seconds: _bgPosition.inSeconds + 10)),
        ),
      ],
    );
  }

  // ── Voice guide toggle row ────────────────────────────────────────────────

  Widget _buildVoiceGuideRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.08),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withOpacity(0.12)),
        ),
        child: Row(
          children: [
            // Icon
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: _voiceEnabled
                    ? AppColors.primary.withOpacity(0.25)
                    : Colors.white.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                _voiceEnabled
                    ? Icons.headphones_rounded
                    : Icons.headphones_outlined,
                color: _voiceEnabled ? AppColors.primary : Colors.white54,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Voice Guide',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w600),
                  ),
                  Text(
                    _voiceLoading
                        ? 'Loading...'
                        : _voiceError != null
                            ? _voiceError!
                            : _voiceEnabled
                                ? (_voicePlaying ? 'Playing...' : 'Ready')
                                : 'AI meditation guide',
                    style: TextStyle(
                      color: _voiceError != null
                          ? AppColors.danger
                          : Colors.white54,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            // Toggle switch
            GestureDetector(
              onTap: _voiceLoading ? null : _toggleVoice,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: 46,
                height: 26,
                decoration: BoxDecoration(
                  color: _voiceEnabled ? AppColors.primary : Colors.white24,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: AnimatedAlign(
                  duration: const Duration(milliseconds: 200),
                  alignment: _voiceEnabled
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    width: 20,
                    height: 20,
                    margin: const EdgeInsets.all(3),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Volume sliders ────────────────────────────────────────────────────────

  Widget _buildVolumeRow() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 8, 28, 0),
      child: Row(
        children: [
          _VolumeSlider(
            icon: Icons.music_note_rounded,
            value: _bgVolume,
            onChanged: (v) {
              setState(() => _bgVolume = v);
              _bgPlayer.setVolume(v);
            },
          ),
          if (_voiceEnabled) ...[
            const SizedBox(width: 12),
            _VolumeSlider(
              icon: Icons.record_voice_over_rounded,
              value: _voiceVolume,
              onChanged: (v) {
                setState(() => _voiceVolume = v);
                _voicePlayer.setVolume(v);
              },
            ),
          ],
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Sub-widgets
// ─────────────────────────────────────────────────────────────────────────────

class _CtrlBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _CtrlBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withOpacity(0.2)),
        ),
        child: Icon(icon, color: Colors.white, size: 26),
      ),
    );
  }
}

class _VolumeSlider extends StatelessWidget {
  final IconData icon;
  final double value;
  final ValueChanged<double> onChanged;
  const _VolumeSlider(
      {required this.icon, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        children: [
          Icon(icon, color: Colors.white54, size: 16),
          Expanded(
            child: SliderTheme(
              data: SliderThemeData(
                trackHeight: 3,
                thumbShape:
                    const RoundSliderThumbShape(enabledThumbRadius: 5),
                overlayShape:
                    const RoundSliderOverlayShape(overlayRadius: 10),
                activeTrackColor: Colors.white60,
                inactiveTrackColor: Colors.white24,
                thumbColor: Colors.white,
                overlayColor: Colors.white12,
              ),
              child: Slider(
                value: value,
                onChanged: onChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
