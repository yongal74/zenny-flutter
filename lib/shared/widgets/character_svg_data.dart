// Character SVG illustrations — kawaii chibi dog style v2
// 5 dog types × 7 evolution stages | viewBox: 240×280

class CharacterSvgData {
  static const List<String> allTypes = ['hana', 'sora', 'tora', 'mizu', 'kaze'];

  static String get(String type, int level) {
    final stage = level.clamp(1, 7);
    switch (type) {
      case 'sora': return _sora(stage);
      case 'tora': return _tora(stage);
      case 'mizu': return _mizu(stage);
      case 'kaze': return _kaze(stage);
      default:     return _hana(stage);
    }
  }

  // [_, headRx, headRy, eyeScale, bodyRx, bodyRy]
  static List<double> _sp(int s) {
    switch (s) {
      case 1: return [0.0, 78.0, 76.0, 1.18, 52.0, 37.0];
      case 2: return [0.0, 76.0, 74.0, 1.12, 54.0, 38.0];
      case 3: return [0.0, 74.0, 72.0, 1.06, 57.0, 39.0];
      case 4: return [0.0, 72.0, 70.0, 1.02, 59.0, 40.0];
      case 5: return [0.0, 70.0, 68.0, 1.00, 61.0, 41.0];
      case 6: return [0.0, 68.0, 66.0, 1.00, 63.0, 42.0];
      default: return [0.0, 66.0, 64.0, 1.00, 65.0, 43.0];
    }
  }

  static String _evoOverlay(int stage, String glow, String mark) {
    if (stage < 6) return '';
    final max = stage == 7;
    return '''
<ellipse cx="120" cy="150" rx="114" ry="126" fill="none" stroke="$glow" stroke-width="${max ? 2.5 : 1.8}" opacity="${max ? 0.6 : 0.35}"/>
<ellipse cx="120" cy="150" rx="104" ry="116" fill="none" stroke="$glow" stroke-width="1" opacity="${max ? 0.35 : 0.18}"/>
<ellipse cx="87" cy="98" rx="26" ry="25" fill="none" stroke="$glow" stroke-width="2.2" opacity="0.55"/>
<ellipse cx="153" cy="98" rx="26" ry="25" fill="none" stroke="$glow" stroke-width="2.2" opacity="0.55"/>
<ellipse cx="120" cy="64" rx="10" ry="9" fill="$mark" opacity="0.92"/>
<ellipse cx="120" cy="64" rx="5.5" ry="5" fill="white" opacity="0.78"/>
<circle cx="119" cy="63" r="2.2" fill="white" opacity="0.96"/>
${max ? '<line x1="120" y1="16" x2="120" y2="-12" stroke="$glow" stroke-width="3" stroke-linecap="round" opacity="0.28"/><line x1="152" y1="24" x2="170" y2="4" stroke="$glow" stroke-width="2.5" stroke-linecap="round" opacity="0.28"/><line x1="88" y1="24" x2="70" y2="4" stroke="$glow" stroke-width="2.5" stroke-linecap="round" opacity="0.28"/><line x1="170" y1="42" x2="192" y2="28" stroke="$glow" stroke-width="2" stroke-linecap="round" opacity="0.22"/><line x1="70" y1="42" x2="48" y2="28" stroke="$glow" stroke-width="2" stroke-linecap="round" opacity="0.22"/><circle cx="87" cy="255" r="24" fill="$glow" opacity="0.2"/><circle cx="153" cy="255" r="24" fill="$glow" opacity="0.2"/>' : ''}
''';
  }

  // ── Kawaii eye builder ────────────────────────────────────────────────────
  static String _eye(double cx, double cy, String irisId, String dark, {double scale = 1.0}) {
    final rw = 22.0 * scale;
    final rh = 20.0 * scale;
    final ri = 16.0 * scale;
    final rp = 9.0  * scale;
    String f(double v) => v.toStringAsFixed(1);
    return '''<ellipse cx="${f(cx)}" cy="${f(cy)}" rx="${f(rw)}" ry="${f(rh)}" fill="white"/>
<ellipse cx="${f(cx)}" cy="${f(cy+1.5)}" rx="${f(ri)}" ry="${f(ri+1)}" fill="url(#$irisId)"/>
<ellipse cx="${f(cx)}" cy="${f(cy+2.5)}" rx="${f(rp)}" ry="${f(rp+0.5)}" fill="$dark"/>
<ellipse cx="${f(cx)}" cy="${f(cy+1.5)}" rx="${f(ri)}" ry="${f(ri+1)}" fill="none" stroke="$dark" stroke-width="0.7" opacity="0.25"/>
<ellipse cx="${f(cx-rp*0.5)}" cy="${f(cy-rp*0.52)}" rx="${f(rp*0.54)}" ry="${f(rp*0.62)}" fill="white" opacity="0.96"/>
<circle cx="${f(cx+rp*0.5)}" cy="${f(cy+rp*0.08)}" r="${f(rp*0.3)}" fill="white" opacity="0.88"/>
<circle cx="${f(cx+rp*0.82)}" cy="${f(cy+rp*0.55)}" r="${f(rp*0.16)}" fill="white" opacity="0.65"/>
<path d="M${f(cx-rw)} ${f(cy-1)} C${f(cx-rw*0.5)} ${f(cy-rh*0.9)} ${f(cx+rw*0.5)} ${f(cy-rh*0.9)} ${f(cx+rw)} ${f(cy-1)}" stroke="$dark" stroke-width="3" stroke-linecap="round" fill="none"/>
<line x1="${f(cx-rw*0.84)}" y1="${f(cy-3)}" x2="${f(cx-rw*1.1)}" y2="${f(cy-rh*0.65)}" stroke="$dark" stroke-width="2.2" stroke-linecap="round"/>
<line x1="${f(cx-rw*0.46)}" y1="${f(cy-rh*0.78)}" x2="${f(cx-rw*0.57)}" y2="${f(cy-rh*1.1)}" stroke="$dark" stroke-width="2" stroke-linecap="round"/>
<line x1="${f(cx-rw*0.04)}" y1="${f(cy-rh*0.87)}" x2="${f(cx-rw*0.02)}" y2="${f(cy-rh*1.2)}" stroke="$dark" stroke-width="2" stroke-linecap="round"/>
<line x1="${f(cx+rw*0.38)}" y1="${f(cy-rh*0.8)}" x2="${f(cx+rw*0.48)}" y2="${f(cy-rh*1.12)}" stroke="$dark" stroke-width="2" stroke-linecap="round"/>
<line x1="${f(cx+rw*0.78)}" y1="${f(cy-rh*0.5)}" x2="${f(cx+rw*1.0)}" y2="${f(cy-rh*0.8)}" stroke="$dark" stroke-width="2" stroke-linecap="round"/>
<path d="M${f(cx-rw*0.65)} ${f(cy+rh*0.65)} C${f(cx-rw*0.2)} ${f(cy+rh*0.92)} ${f(cx+rw*0.2)} ${f(cy+rh*0.92)} ${f(cx+rw*0.65)} ${f(cy+rh*0.65)}" stroke="$dark" stroke-width="1.2" stroke-linecap="round" fill="none" opacity="0.4"/>''';
  }

  // ── HANA — 핑크 말티즈 ────────────────────────────────────────────────────
  static String _hana(int stage) {
    final sp = _sp(stage);
    final hRx = sp[1]; final hRy = sp[2];
    final eyeSc = sp[3];
    final bRx = sp[4]; final bRy = sp[5];
    final evo = _evoOverlay(stage, '#FF6BAE', '#E040FB');
    final acc = _hanaAcc(stage);
    return '''<svg viewBox="0 0 240 280" xmlns="http://www.w3.org/2000/svg">
<defs>
  <radialGradient id="hFur" cx="40%" cy="28%" r="68%">
    <stop offset="0%" stop-color="#FFF5F8"/>
    <stop offset="38%" stop-color="#FFE0EE"/>
    <stop offset="72%" stop-color="#FFC8DE"/>
    <stop offset="100%" stop-color="#FF94BE"/>
  </radialGradient>
  <radialGradient id="hBody" cx="38%" cy="25%" r="72%">
    <stop offset="0%" stop-color="#FFF0F6"/>
    <stop offset="55%" stop-color="#FFCCE0"/>
    <stop offset="100%" stop-color="#FF9CC8"/>
  </radialGradient>
  <linearGradient id="hEar" x1="20%" y1="0%" x2="80%" y2="100%">
    <stop offset="0%" stop-color="#FFD6EA"/>
    <stop offset="50%" stop-color="#FFB0D0"/>
    <stop offset="100%" stop-color="#FF7AB0"/>
  </linearGradient>
  <linearGradient id="hEarIn" x1="0%" y1="0%" x2="100%" y2="100%">
    <stop offset="0%" stop-color="#FFE8F2"/>
    <stop offset="100%" stop-color="#FFAAD2"/>
  </linearGradient>
  <radialGradient id="hIris" cx="32%" cy="22%" r="72%">
    <stop offset="0%" stop-color="#F5AAFF"/>
    <stop offset="30%" stop-color="#CC44FF"/>
    <stop offset="65%" stop-color="#9400D3"/>
    <stop offset="100%" stop-color="#4A0080"/>
  </radialGradient>
  <radialGradient id="hGlow" cx="50%" cy="45%" r="55%">
    <stop offset="0%" stop-color="#FF94BE" stop-opacity="0.32"/>
    <stop offset="100%" stop-color="#FF94BE" stop-opacity="0"/>
  </radialGradient>
  <radialGradient id="hNose" cx="35%" cy="30%" r="65%">
    <stop offset="0%" stop-color="#FF6699"/>
    <stop offset="100%" stop-color="#CC1155"/>
  </radialGradient>
</defs>

<ellipse cx="120" cy="152" rx="112" ry="118" fill="url(#hGlow)"/>
<ellipse cx="120" cy="268" rx="54" ry="6" fill="#CC7799" opacity="0.18"/>

<!-- tail -->
<path d="M162 226 C180 216 196 204 190 192 C184 180 168 184 163 198 C158 210 160 222 162 226 Z" fill="url(#hFur)"/>
<ellipse cx="182" cy="196" rx="10" ry="9" fill="white" opacity="0.5"/>

<!-- body -->
<ellipse cx="120" cy="222" rx="${bRx.toStringAsFixed(0)}" ry="${bRy.toStringAsFixed(0)}" fill="url(#hBody)"/>
<ellipse cx="106" cy="208" rx="28" ry="18" fill="white" opacity="0.3"/>
<ellipse cx="120" cy="230" rx="32" ry="22" fill="white" opacity="0.42"/>

<!-- ears (behind head) -->
<path d="M58 82 C42 72 28 78 26 96 C22 118 30 150 40 166 C48 180 62 182 70 170 C78 156 78 126 76 102 C74 86 66 78 58 82 Z" fill="url(#hEar)"/>
<path d="M62 90 C50 82 38 88 36 104 C32 124 38 152 46 166 C52 176 62 176 66 166 C70 152 70 122 68 102 C66 88 66 88 62 90 Z" fill="url(#hEarIn)" opacity="0.7"/>
<path d="M48 100 C44 114 42 136 46 156" stroke="white" stroke-width="2.5" stroke-linecap="round" fill="none" opacity="0.5"/>
<path d="M182 82 C198 72 212 78 214 96 C218 118 210 150 200 166 C192 180 178 182 170 170 C162 156 162 126 164 102 C166 86 174 78 182 82 Z" fill="url(#hEar)"/>
<path d="M178 90 C190 82 202 88 204 104 C208 124 202 152 194 166 C188 176 178 176 174 166 C170 152 170 122 172 102 C174 88 174 88 178 90 Z" fill="url(#hEarIn)" opacity="0.7"/>
<path d="M192 100 C196 114 198 136 194 156" stroke="white" stroke-width="2.5" stroke-linecap="round" fill="none" opacity="0.5"/>

<!-- head -->
<ellipse cx="121" cy="103" rx="${(hRx+1.5).toStringAsFixed(0)}" ry="${(hRy+1.5).toStringAsFixed(0)}" fill="#FF94BE" opacity="0.14"/>
<ellipse cx="120" cy="102" rx="${hRx.toStringAsFixed(0)}" ry="${hRy.toStringAsFixed(0)}" fill="url(#hFur)"/>
<ellipse cx="92" cy="75" rx="26" ry="18" fill="white" opacity="0.22"/>

<!-- fur tuft -->
<path d="M102 38 C108 26 116 22 120 26 C124 22 132 26 138 38" stroke="#FFCDE0" stroke-width="7" stroke-linecap="round" fill="none"/>
<path d="M110 32 C115 20 120 18 120 26" stroke="#FFB8D4" stroke-width="5.5" stroke-linecap="round" fill="none"/>
<path d="M130 32 C125 20 120 18 120 26" stroke="#FFB8D4" stroke-width="5" stroke-linecap="round" fill="none"/>

<!-- cheek blush -->
<ellipse cx="70" cy="116" rx="24" ry="15" fill="#FF8BB8" opacity="0.38"/>
<ellipse cx="170" cy="116" rx="24" ry="15" fill="#FF8BB8" opacity="0.38"/>

<!-- eyes -->
${_eye(87, 98, 'hIris', '#3D0055', scale: eyeSc)}
${_eye(153, 98, 'hIris', '#3D0055', scale: eyeSc)}
$evo

<!-- eyebrows -->
<path d="M68 78 C76 69 98 68 110 74" stroke="#CC5588" stroke-width="3" stroke-linecap="round" fill="none"/>
<path d="M130 74 C142 68 164 69 172 78" stroke="#CC5588" stroke-width="3" stroke-linecap="round" fill="none"/>

<!-- nose — heart -->
<path d="M113 129 C113 125 120 122 120 127 C120 122 127 125 127 129 C127 134 120 139 120 139 C120 139 113 134 113 129 Z" fill="url(#hNose)"/>
<ellipse cx="116" cy="126" rx="3" ry="2" fill="white" opacity="0.72"/>

<!-- mouth -->
<path d="M111 143 C115 150 119 148 120 143 C121 148 125 150 129 143" stroke="#CC2266" stroke-width="2.2" stroke-linecap="round" fill="none"/>

<!-- collar -->
<rect x="93" y="164" width="54" height="14" rx="7" fill="#CC44FF"/>
<rect x="93" y="165" width="54" height="5" rx="2.5" fill="#E888FF" opacity="0.55"/>
<ellipse cx="120" cy="171" rx="9" ry="8" fill="#FF94BE"/>
<ellipse cx="118" cy="169" rx="3.5" ry="2.5" fill="white" opacity="0.78"/>

<!-- paws -->
<ellipse cx="88" cy="254" rx="23" ry="16" fill="url(#hFur)"/>
<ellipse cx="152" cy="254" rx="23" ry="16" fill="url(#hFur)"/>
<ellipse cx="79" cy="258" rx="6" ry="4.5" fill="#FFB8D4"/>
<ellipse cx="88" cy="261" rx="6" ry="4.5" fill="#FFB8D4"/>
<ellipse cx="97" cy="258" rx="6" ry="4.5" fill="#FFB8D4"/>
<ellipse cx="143" cy="258" rx="6" ry="4.5" fill="#FFB8D4"/>
<ellipse cx="152" cy="261" rx="6" ry="4.5" fill="#FFB8D4"/>
<ellipse cx="161" cy="258" rx="6" ry="4.5" fill="#FFB8D4"/>

$acc

<!-- sparkles -->
<path d="M34 62 L35.5 55 L37 62 L44 63.5 L37 65 L35.5 72 L34 65 L27 63.5 Z" fill="#FF94BE" opacity="0.85"/>
<path d="M200 56 L201 50 L202 56 L208 57 L202 58 L201 64 L200 58 L194 57 Z" fill="#CC44FF" opacity="0.8"/>
<circle cx="30" cy="140" r="3.5" fill="#FF94BE" opacity="0.7"/>
<circle cx="210" cy="134" r="3" fill="#FF94BE" opacity="0.7"/>
</svg>''';
  }

  static String _hanaAcc(int stage) {
    switch (stage) {
      case 1: case 2: return '''
<path d="M108 40 C102 32 96 34 98 40 C100 46 107 46 108 40 Z" fill="#FF5599"/>
<path d="M132 40 C138 32 144 34 142 40 C140 46 133 46 132 40 Z" fill="#FF5599"/>
<ellipse cx="120" cy="40" rx="8" ry="5" fill="#FF2277"/>
<ellipse cx="120" cy="39" rx="4.5" ry="2.8" fill="#FF88BB"/>
<ellipse cx="119" cy="38" rx="1.8" ry="1.3" fill="white" opacity="0.9"/>''';
      case 3: case 4: return '''
<g transform="translate(120,34)">
  <ellipse cx="0" cy="-11" rx="7" ry="4.5" fill="#FFB7C5" transform="rotate(0)"/>
  <ellipse cx="0" cy="-11" rx="7" ry="4.5" fill="#FF85A1" transform="rotate(72)"/>
  <ellipse cx="0" cy="-11" rx="7" ry="4.5" fill="#FFB7C5" transform="rotate(144)"/>
  <ellipse cx="0" cy="-11" rx="7" ry="4.5" fill="#FF85A1" transform="rotate(216)"/>
  <ellipse cx="0" cy="-11" rx="7" ry="4.5" fill="#FFB7C5" transform="rotate(288)"/>
  <circle cx="0" cy="0" r="6" fill="#FF2277"/>
  <circle cx="0" cy="0" r="3" fill="#FFE0EE"/>
  <circle cx="-1" cy="-1" r="1.2" fill="white" opacity="0.95"/>
</g>''';
      case 5: case 6: return '''
<path d="M88 44 C96 32 108 26 120 26 C132 26 144 32 152 44 C146 48 132 52 120 52 C108 52 94 48 88 44 Z" fill="#CC44FF"/>
<path d="M88 44 C108 50 132 50 152 44 C146 48 132 52 120 52 C108 52 94 48 88 44 Z" fill="#9900BB"/>
<ellipse cx="120" cy="28" rx="7" ry="6" fill="#FF94BE"/>
<ellipse cx="120" cy="27" rx="3.5" ry="3" fill="white"/>
<ellipse cx="106" cy="38" rx="4" ry="3.5" fill="#9900BB"/>
<ellipse cx="134" cy="38" rx="4" ry="3.5" fill="#9900BB"/>
<ellipse cx="95" cy="43" rx="3" ry="2.5" fill="#BB00DD"/>
<ellipse cx="145" cy="43" rx="3" ry="2.5" fill="#BB00DD"/>''';
      default: return '''
<ellipse cx="120" cy="10" rx="52" ry="7" fill="#CC44FF" opacity="0.4"/>
<ellipse cx="120" cy="10" rx="52" ry="7" fill="none" stroke="#FF94BE" stroke-width="2.5" opacity="0.95"/>
<path d="M86 44 C90 30 104 22 120 22 C136 22 150 30 154 44 C148 50 134 55 120 55 C106 55 92 50 86 44 Z" fill="#CC44FF"/>
<path d="M86 44 C106 52 134 52 154 44 C148 50 134 55 120 55 C106 55 92 50 86 44 Z" fill="#7700AA"/>
<ellipse cx="120" cy="24" rx="8" ry="7" fill="#FFD700"/>
<ellipse cx="120" cy="23" rx="4" ry="3.5" fill="white"/>
<ellipse cx="120" cy="22" rx="1.8" ry="1.5" fill="white" opacity="0.95"/>
<ellipse cx="104" cy="36" rx="4.5" ry="4" fill="#AA00DD"/>
<ellipse cx="136" cy="36" rx="4.5" ry="4" fill="#AA00DD"/>
<path d="M34 28 L35.5 22 L37 28 L43 29.5 L37 31 L35.5 37 L34 31 L28 29.5 Z" fill="#FFD700"/>
<path d="M197 24 L198 19 L199 24 L204 25 L199 26 L198 31 L197 26 L192 25 Z" fill="#FFD700"/>''';
    }
  }

  // ── SORA — 블루 허스키 ────────────────────────────────────────────────────
  static String _sora(int stage) {
    final sp = _sp(stage);
    final hRx = sp[1]; final hRy = sp[2];
    final eyeSc = sp[3];
    final bRx = sp[4]; final bRy = sp[5];
    final evo = _evoOverlay(stage, '#64B5F6', '#00E5FF');
    final acc = _soraAcc(stage);
    return '''<svg viewBox="0 0 240 280" xmlns="http://www.w3.org/2000/svg">
<defs>
  <radialGradient id="sFur" cx="40%" cy="28%" r="68%">
    <stop offset="0%" stop-color="#E8F4FF"/>
    <stop offset="40%" stop-color="#BBDEFB"/>
    <stop offset="75%" stop-color="#90CAF9"/>
    <stop offset="100%" stop-color="#5B9BD5"/>
  </radialGradient>
  <radialGradient id="sBody" cx="38%" cy="25%" r="72%">
    <stop offset="0%" stop-color="#EEF6FF"/>
    <stop offset="55%" stop-color="#C5E0F8"/>
    <stop offset="100%" stop-color="#82B8E8"/>
  </radialGradient>
  <radialGradient id="sEarIn" cx="50%" cy="40%" r="65%">
    <stop offset="0%" stop-color="#FFE0D0"/>
    <stop offset="100%" stop-color="#FFAA88"/>
  </radialGradient>
  <radialGradient id="sIris" cx="30%" cy="20%" r="75%">
    <stop offset="0%" stop-color="#E0F4FF"/>
    <stop offset="28%" stop-color="#29B6F6"/>
    <stop offset="62%" stop-color="#0277BD"/>
    <stop offset="100%" stop-color="#00263A"/>
  </radialGradient>
  <radialGradient id="sGlow" cx="50%" cy="45%" r="55%">
    <stop offset="0%" stop-color="#64B5F6" stop-opacity="0.32"/>
    <stop offset="100%" stop-color="#64B5F6" stop-opacity="0"/>
  </radialGradient>
  <radialGradient id="sMask" cx="50%" cy="50%" r="55%">
    <stop offset="0%" stop-color="#FFFFFF"/>
    <stop offset="100%" stop-color="#E8F4FF"/>
  </radialGradient>
</defs>

<ellipse cx="120" cy="152" rx="112" ry="118" fill="url(#sGlow)"/>
<ellipse cx="120" cy="268" rx="54" ry="6" fill="#4488BB" opacity="0.18"/>

<!-- tail — fluffy curled -->
<path d="M160 220 C176 208 188 194 184 182 C180 170 166 172 162 184 C158 196 160 214 160 220 Z" fill="url(#sFur)"/>
<ellipse cx="178" cy="186" rx="10" ry="9" fill="white" opacity="0.55"/>

<!-- body -->
<ellipse cx="120" cy="222" rx="${bRx.toStringAsFixed(0)}" ry="${bRy.toStringAsFixed(0)}" fill="url(#sBody)"/>
<ellipse cx="108" cy="208" rx="26" ry="17" fill="white" opacity="0.35"/>
<!-- chest white patch -->
<ellipse cx="120" cy="226" rx="30" ry="24" fill="white" opacity="0.55"/>

<!-- ears — pointed husky -->
<path d="M62 80 C48 58 46 30 58 34 C70 38 82 62 82 84 Z" fill="url(#sFur)"/>
<path d="M64 80 C52 60 52 36 62 40 C70 44 80 66 78 82 Z" fill="url(#sEarIn)" opacity="0.75"/>
<path d="M178 80 C192 58 194 30 182 34 C170 38 158 62 158 84 Z" fill="url(#sFur)"/>
<path d="M176 80 C188 60 188 36 178 40 C170 44 160 66 162 82 Z" fill="url(#sEarIn)" opacity="0.75"/>

<!-- head -->
<ellipse cx="121" cy="103" rx="${(hRx+1.5).toStringAsFixed(0)}" ry="${(hRy+1.5).toStringAsFixed(0)}" fill="#5B9BD5" opacity="0.14"/>
<ellipse cx="120" cy="102" rx="${hRx.toStringAsFixed(0)}" ry="${hRy.toStringAsFixed(0)}" fill="url(#sFur)"/>

<!-- husky face mask — white lower face -->
<ellipse cx="120" cy="120" rx="54" ry="42" fill="url(#sMask)" opacity="0.82"/>
<!-- dark mask around eyes -->
<ellipse cx="87" cy="95" rx="28" ry="22" fill="#78B8E8" opacity="0.28"/>
<ellipse cx="153" cy="95" rx="28" ry="22" fill="#78B8E8" opacity="0.28"/>

<ellipse cx="92" cy="72" rx="24" ry="16" fill="white" opacity="0.2"/>

<!-- blush -->
<ellipse cx="68" cy="118" rx="22" ry="14" fill="#64B5F6" opacity="0.35"/>
<ellipse cx="172" cy="118" rx="22" ry="14" fill="#64B5F6" opacity="0.35"/>

<!-- eyes -->
${_eye(87, 98, 'sIris', '#001C2E', scale: eyeSc)}
${_eye(153, 98, 'sIris', '#001C2E', scale: eyeSc)}
$evo

<!-- eyebrows -->
<path d="M68 77 C76 68 98 67 110 73" stroke="#3A6A9A" stroke-width="3" stroke-linecap="round" fill="none"/>
<path d="M130 73 C142 67 164 68 172 77" stroke="#3A6A9A" stroke-width="3" stroke-linecap="round" fill="none"/>

<!-- nose — husky black -->
<ellipse cx="120" cy="128" rx="13" ry="9" fill="#1A1A2E"/>
<ellipse cx="115" cy="125" rx="4.5" ry="3" fill="white" opacity="0.55"/>
<ellipse cx="125" cy="131" rx="2" ry="1.5" fill="#333355" opacity="0.6"/>

<!-- mouth -->
<path d="M110 140 C115 148 119 146 120 141 C121 146 125 148 130 140" stroke="#1A2A3A" stroke-width="2.2" stroke-linecap="round" fill="none"/>

<!-- collar -->
<rect x="93" y="164" width="54" height="14" rx="7" fill="#1565C0"/>
<rect x="93" y="165" width="54" height="5" rx="2.5" fill="#42A5F5" opacity="0.55"/>
<ellipse cx="120" cy="171" rx="9" ry="8" fill="#00B0FF"/>
<ellipse cx="118" cy="169" rx="3.5" ry="2.5" fill="white" opacity="0.78"/>

<!-- paws -->
<ellipse cx="88" cy="254" rx="23" ry="16" fill="url(#sFur)"/>
<ellipse cx="152" cy="254" rx="23" ry="16" fill="url(#sFur)"/>
<ellipse cx="79" cy="258" rx="6" ry="4.5" fill="#C5E0F8"/>
<ellipse cx="88" cy="261" rx="6" ry="4.5" fill="#C5E0F8"/>
<ellipse cx="97" cy="258" rx="6" ry="4.5" fill="#C5E0F8"/>
<ellipse cx="143" cy="258" rx="6" ry="4.5" fill="#C5E0F8"/>
<ellipse cx="152" cy="261" rx="6" ry="4.5" fill="#C5E0F8"/>
<ellipse cx="161" cy="258" rx="6" ry="4.5" fill="#C5E0F8"/>

$acc

<path d="M34 62 L35.5 56 L37 62 L43 63.5 L37 65 L35.5 71 L34 65 L28 63.5 Z" fill="#64B5F6" opacity="0.8"/>
<path d="M200 56 L201 51 L202 56 L207 57 L202 58 L201 63 L200 58 L195 57 Z" fill="#00B0FF" opacity="0.75"/>
<circle cx="30" cy="140" r="3.5" fill="#90CAF9" opacity="0.7"/>
<circle cx="210" cy="134" r="3" fill="#90CAF9" opacity="0.7"/>
</svg>''';
  }

  static String _soraAcc(int stage) {
    switch (stage) {
      case 1: case 2: return '''
<rect x="95" y="152" width="50" height="12" rx="6" fill="#1565C0" opacity="0.0"/>
<path d="M95 156 C100 148 108 144 120 146 C132 144 140 148 145 156 C140 162 130 165 120 165 C110 165 100 162 95 156 Z" fill="#1565C0" opacity="0.85"/>
<path d="M96 157 C108 162 132 162 144 157" stroke="#42A5F5" stroke-width="1.5" fill="none" opacity="0.6"/>''';
      case 3: case 4: return '''
<g transform="translate(120,32)">
  <path d="M0 -14 L2.5 -5 L11 -5 L4 1 L6.5 10 L0 4.5 L-6.5 10 L-4 1 L-11 -5 L-2.5 -5 Z" fill="#B0E0FF" opacity="0.9"/>
  <path d="M0 -9 L1.5 -4 L6.5 -4 L2.5 0.5 L4 5.5 L0 2.5 L-4 5.5 L-2.5 0.5 L-6.5 -4 L-1.5 -4 Z" fill="white" opacity="0.7"/>
  <circle cx="0" cy="0" r="3.5" fill="#64B5F6"/>
</g>''';
      case 5: case 6: return '''
<path d="M90 44 C96 33 108 27 120 27 C132 27 144 33 150 44 C145 48 132 52 120 52 C108 52 95 48 90 44 Z" fill="#1565C0"/>
<path d="M90 44 C108 50 132 50 150 44 C145 48 132 52 120 52 C108 52 95 48 90 44 Z" fill="#0D47A1"/>
<ellipse cx="120" cy="29" rx="7" ry="6" fill="#00E5FF"/>
<ellipse cx="120" cy="28" rx="3.5" ry="3" fill="white"/>
<ellipse cx="106" cy="38" rx="4" ry="3.5" fill="#0D47A1"/>
<ellipse cx="134" cy="38" rx="4" ry="3.5" fill="#0D47A1"/>''';
      default: return '''
<ellipse cx="120" cy="10" rx="52" ry="7" fill="#1565C0" opacity="0.4"/>
<ellipse cx="120" cy="10" rx="52" ry="7" fill="none" stroke="#00E5FF" stroke-width="2.5" opacity="0.95"/>
<path d="M88 44 L92 32 L98 44 L106 26 L114 44 L120 22 L126 44 L134 26 L142 44 L148 32 L152 44 C148 48 134 52 120 52 C106 52 92 48 88 44 Z" fill="#1565C0"/>
<path d="M88 44 C106 50 134 50 152 44 C148 48 134 52 120 52 C106 52 92 48 88 44 Z" fill="#0D47A1"/>
<ellipse cx="120" cy="26" rx="8" ry="7" fill="#FFD700"/>
<ellipse cx="120" cy="25" rx="4" ry="3.5" fill="white"/>
<path d="M34 28 L35.5 22 L37 28 L43 29.5 L37 31 L35.5 37 L34 31 L28 29.5 Z" fill="#FFD700"/>
<path d="M197 24 L198 19 L199 24 L204 25 L199 26 L198 31 L197 26 L192 25 Z" fill="#FFD700"/>''';
    }
  }

  // ── TORA — 골드 시바이누 ──────────────────────────────────────────────────
  static String _tora(int stage) {
    final sp = _sp(stage);
    final hRx = sp[1]; final hRy = sp[2];
    final eyeSc = sp[3];
    final bRx = sp[4]; final bRy = sp[5];
    final evo = _evoOverlay(stage, '#FFB300', '#FF6D00');
    final acc = _toraAcc(stage);
    return '''<svg viewBox="0 0 240 280" xmlns="http://www.w3.org/2000/svg">
<defs>
  <radialGradient id="tFur" cx="40%" cy="28%" r="68%">
    <stop offset="0%" stop-color="#FFF8E1"/>
    <stop offset="35%" stop-color="#FFCC60"/>
    <stop offset="70%" stop-color="#FFA820"/>
    <stop offset="100%" stop-color="#E65100"/>
  </radialGradient>
  <radialGradient id="tBody" cx="38%" cy="25%" r="72%">
    <stop offset="0%" stop-color="#FFF3D0"/>
    <stop offset="55%" stop-color="#FFB830"/>
    <stop offset="100%" stop-color="#E67800"/>
  </radialGradient>
  <radialGradient id="tCream" cx="50%" cy="40%" r="60%">
    <stop offset="0%" stop-color="#FFFFFF"/>
    <stop offset="60%" stop-color="#FFF8E8"/>
    <stop offset="100%" stop-color="#FFECC0"/>
  </radialGradient>
  <radialGradient id="tIris" cx="30%" cy="20%" r="75%">
    <stop offset="0%" stop-color="#FFE082"/>
    <stop offset="28%" stop-color="#E65100"/>
    <stop offset="62%" stop-color="#BF360C"/>
    <stop offset="100%" stop-color="#3E1000"/>
  </radialGradient>
  <radialGradient id="tGlow" cx="50%" cy="45%" r="55%">
    <stop offset="0%" stop-color="#FFB300" stop-opacity="0.32"/>
    <stop offset="100%" stop-color="#FFB300" stop-opacity="0"/>
  </radialGradient>
</defs>

<ellipse cx="120" cy="152" rx="112" ry="118" fill="url(#tGlow)"/>
<ellipse cx="120" cy="268" rx="54" ry="6" fill="#AA6600" opacity="0.18"/>

<!-- tail — shiba curl -->
<path d="M158 216 C172 200 186 184 186 170 C186 158 176 154 168 162 C160 170 158 192 158 216 Z" fill="url(#tFur)"/>
<ellipse cx="180" cy="172" rx="10" ry="8" fill="#FFF8E1" opacity="0.6"/>
<path d="M166 168 C172 162 178 164 178 172" stroke="#FFF8E1" stroke-width="3" stroke-linecap="round" fill="none" opacity="0.7"/>

<!-- body -->
<ellipse cx="120" cy="222" rx="${bRx.toStringAsFixed(0)}" ry="${bRy.toStringAsFixed(0)}" fill="url(#tBody)"/>
<ellipse cx="108" cy="208" rx="26" ry="17" fill="#FFF8E1" opacity="0.3"/>
<ellipse cx="120" cy="228" rx="30" ry="22" fill="url(#tCream)" opacity="0.55"/>

<!-- ears — shiba pointed -->
<path d="M60 80 C50 60 50 32 62 36 C74 40 84 66 82 86 Z" fill="url(#tFur)"/>
<path d="M64 80 C56 62 56 38 66 42 C74 46 82 68 80 84 Z" fill="#FFCC88" opacity="0.55"/>
<path d="M180 80 C190 60 190 32 178 36 C166 40 156 66 158 86 Z" fill="url(#tFur)"/>
<path d="M176 80 C184 62 184 38 174 42 C166 46 158 68 160 84 Z" fill="#FFCC88" opacity="0.55"/>

<!-- head -->
<ellipse cx="121" cy="103" rx="${(hRx+1.5).toStringAsFixed(0)}" ry="${(hRy+1.5).toStringAsFixed(0)}" fill="#E65100" opacity="0.14"/>
<ellipse cx="120" cy="102" rx="${hRx.toStringAsFixed(0)}" ry="${hRy.toStringAsFixed(0)}" fill="url(#tFur)"/>

<!-- shiba cream muzzle -->
<ellipse cx="120" cy="122" rx="48" ry="34" fill="url(#tCream)" opacity="0.78"/>
<!-- shiba cheek puffs (tan) -->
<ellipse cx="74" cy="108" rx="26" ry="18" fill="#FFAA40" opacity="0.42"/>
<ellipse cx="166" cy="108" rx="26" ry="18" fill="#FFAA40" opacity="0.42"/>

<ellipse cx="92" cy="72" rx="24" ry="16" fill="white" opacity="0.2"/>

<!-- blush -->
<ellipse cx="69" cy="118" rx="22" ry="13" fill="#FF8C00" opacity="0.32"/>
<ellipse cx="171" cy="118" rx="22" ry="13" fill="#FF8C00" opacity="0.32"/>

<!-- eyes -->
${_eye(87, 98, 'tIris', '#200800', scale: eyeSc)}
${_eye(153, 98, 'tIris', '#200800', scale: eyeSc)}
$evo

<!-- shiba eyebrow marks (cream) -->
<ellipse cx="87" cy="76" rx="12" ry="6" fill="#FFF8E1" opacity="0.75"/>
<ellipse cx="153" cy="76" rx="12" ry="6" fill="#FFF8E1" opacity="0.75"/>
<!-- eyebrows -->
<path d="M70 78 C78 69 100 68 112 74" stroke="#BF360C" stroke-width="3" stroke-linecap="round" fill="none"/>
<path d="M128 74 C140 68 162 69 170 78" stroke="#BF360C" stroke-width="3" stroke-linecap="round" fill="none"/>

<!-- nose -->
<ellipse cx="120" cy="128" rx="13" ry="9" fill="#2C0A00"/>
<ellipse cx="115" cy="125" rx="4" ry="2.8" fill="white" opacity="0.55"/>

<!-- mouth -->
<path d="M110 141 C115 149 119 147 120 142 C121 147 125 149 130 141" stroke="#2C0800" stroke-width="2.2" stroke-linecap="round" fill="none"/>

<!-- collar -->
<rect x="93" y="164" width="54" height="14" rx="7" fill="#BF360C"/>
<rect x="93" y="165" width="54" height="5" rx="2.5" fill="#FF6D00" opacity="0.55"/>
<ellipse cx="120" cy="171" rx="9" ry="8" fill="#FFB300"/>
<ellipse cx="118" cy="169" rx="3.5" ry="2.5" fill="white" opacity="0.78"/>

<!-- paws -->
<ellipse cx="88" cy="254" rx="23" ry="16" fill="url(#tFur)"/>
<ellipse cx="152" cy="254" rx="23" ry="16" fill="url(#tFur)"/>
<ellipse cx="79" cy="258" rx="6" ry="4.5" fill="#FFCC88"/>
<ellipse cx="88" cy="261" rx="6" ry="4.5" fill="#FFCC88"/>
<ellipse cx="97" cy="258" rx="6" ry="4.5" fill="#FFCC88"/>
<ellipse cx="143" cy="258" rx="6" ry="4.5" fill="#FFCC88"/>
<ellipse cx="152" cy="261" rx="6" ry="4.5" fill="#FFCC88"/>
<ellipse cx="161" cy="258" rx="6" ry="4.5" fill="#FFCC88"/>

$acc

<path d="M34 62 L35.5 56 L37 62 L44 63.5 L37 65 L35.5 71 L34 65 L27 63.5 Z" fill="#FFB300" opacity="0.85"/>
<path d="M200 56 L201 51 L202 56 L207 57 L202 58 L201 63 L200 58 L195 57 Z" fill="#FFD700" opacity="0.8"/>
<circle cx="30" cy="140" r="3.5" fill="#FFCC60" opacity="0.7"/>
<circle cx="210" cy="134" r="3" fill="#FFCC60" opacity="0.7"/>
</svg>''';
  }

  static String _toraAcc(int stage) {
    switch (stage) {
      case 1: case 2: return '''
<path d="M106 38 C98 28 90 32 94 40 C98 48 107 46 106 38 Z" fill="#E65100"/>
<path d="M134 38 C142 28 150 32 146 40 C142 48 133 46 134 38 Z" fill="#E65100"/>
<ellipse cx="120" cy="38" rx="9" ry="5.5" fill="#BF360C"/>
<ellipse cx="120" cy="37" rx="5" ry="3" fill="#FF8A65"/>
<ellipse cx="119" cy="36" rx="2" ry="1.3" fill="white" opacity="0.9"/>''';
      case 3: case 4: return '''
<g transform="translate(120,33)">
  <ellipse cx="0" cy="-13" rx="7.5" ry="5" fill="#FFE082" transform="rotate(0)"/>
  <ellipse cx="0" cy="-13" rx="7.5" ry="5" fill="#FFCA28" transform="rotate(45)"/>
  <ellipse cx="0" cy="-13" rx="7.5" ry="5" fill="#FFE082" transform="rotate(90)"/>
  <ellipse cx="0" cy="-13" rx="7.5" ry="5" fill="#FFCA28" transform="rotate(135)"/>
  <ellipse cx="0" cy="-13" rx="7.5" ry="5" fill="#FFE082" transform="rotate(180)"/>
  <ellipse cx="0" cy="-13" rx="7.5" ry="5" fill="#FFCA28" transform="rotate(225)"/>
  <ellipse cx="0" cy="-13" rx="7.5" ry="5" fill="#FFE082" transform="rotate(270)"/>
  <ellipse cx="0" cy="-13" rx="7.5" ry="5" fill="#FFCA28" transform="rotate(315)"/>
  <circle cx="0" cy="0" r="6.5" fill="#5D4037"/>
  <circle cx="0" cy="0" r="3" fill="#3E2723"/>
  <circle cx="-1" cy="-1" r="1.3" fill="#8D6E63" opacity="0.9"/>
</g>''';
      case 5: case 6: return '''
<path d="M90 44 C96 32 108 26 120 26 C132 26 144 32 150 44 C144 48 132 52 120 52 C108 52 96 48 90 44 Z" fill="#FFB300"/>
<path d="M90 44 C108 50 132 50 150 44 C144 48 132 52 120 52 C108 52 96 48 90 44 Z" fill="#E65100"/>
<ellipse cx="120" cy="28" rx="7" ry="6" fill="#FF6D00"/>
<ellipse cx="120" cy="27" rx="3.5" ry="3" fill="#FFF8E1"/>
<ellipse cx="106" cy="38" rx="4" ry="3.5" fill="#E65100"/>
<ellipse cx="134" cy="38" rx="4" ry="3.5" fill="#E65100"/>''';
      default: return '''
<ellipse cx="120" cy="10" rx="52" ry="7" fill="#FFB300" opacity="0.4"/>
<ellipse cx="120" cy="10" rx="52" ry="7" fill="none" stroke="#FFD700" stroke-width="2.5" opacity="0.95"/>
<path d="M88 44 L92 30 L98 44 L106 24 L114 44 L120 20 L126 44 L134 24 L142 44 L148 30 L152 44 C148 48 134 52 120 52 C106 52 92 48 88 44 Z" fill="#FFB300"/>
<path d="M88 44 C106 50 134 50 152 44 C148 48 134 52 120 52 C106 52 92 48 88 44 Z" fill="#BF360C" opacity="0.7"/>
<ellipse cx="120" cy="24" rx="8" ry="7" fill="#FF6D00"/>
<ellipse cx="120" cy="23" rx="4" ry="3.5" fill="#FFF9C4"/>
<path d="M34 28 L35.5 22 L37 28 L43 29.5 L37 31 L35.5 37 L34 31 L28 29.5 Z" fill="#FFD700"/>
<path d="M197 24 L198 19 L199 24 L204 25 L199 26 L198 31 L197 26 L192 25 Z" fill="#FFD700"/>''';
    }
  }

  // ── MIZU — 청록 푸들 ──────────────────────────────────────────────────────
  static String _mizu(int stage) {
    final sp = _sp(stage);
    final hRx = sp[1]; final hRy = sp[2];
    final eyeSc = sp[3];
    final bRx = sp[4]; final bRy = sp[5];
    final evo = _evoOverlay(stage, '#4DD0E1', '#00E5FF');
    final acc = _mizuAcc(stage);
    return '''<svg viewBox="0 0 240 280" xmlns="http://www.w3.org/2000/svg">
<defs>
  <radialGradient id="mFur" cx="40%" cy="28%" r="68%">
    <stop offset="0%" stop-color="#E0FFFF"/>
    <stop offset="38%" stop-color="#80DEEA"/>
    <stop offset="72%" stop-color="#26C6DA"/>
    <stop offset="100%" stop-color="#00838F"/>
  </radialGradient>
  <radialGradient id="mBody" cx="38%" cy="25%" r="72%">
    <stop offset="0%" stop-color="#E0F7FA"/>
    <stop offset="55%" stop-color="#4DD0E1"/>
    <stop offset="100%" stop-color="#00838F"/>
  </radialGradient>
  <radialGradient id="mEar" cx="50%" cy="50%" r="58%">
    <stop offset="0%" stop-color="#B2EBF2"/>
    <stop offset="55%" stop-color="#4DD0E1"/>
    <stop offset="100%" stop-color="#006064"/>
  </radialGradient>
  <radialGradient id="mIris" cx="30%" cy="20%" r="75%">
    <stop offset="0%" stop-color="#E0FFFF"/>
    <stop offset="28%" stop-color="#00BCD4"/>
    <stop offset="62%" stop-color="#00697A"/>
    <stop offset="100%" stop-color="#001C22"/>
  </radialGradient>
  <radialGradient id="mGlow" cx="50%" cy="45%" r="55%">
    <stop offset="0%" stop-color="#4DD0E1" stop-opacity="0.32"/>
    <stop offset="100%" stop-color="#4DD0E1" stop-opacity="0"/>
  </radialGradient>
</defs>

<ellipse cx="120" cy="152" rx="112" ry="118" fill="url(#mGlow)"/>
<ellipse cx="120" cy="268" rx="54" ry="6" fill="#006064" opacity="0.18"/>

<!-- tail — poodle pompom -->
<circle cx="176" cy="208" r="22" fill="url(#mFur)"/>
<circle cx="170" cy="202" r="13" fill="#B2EBF2" opacity="0.5"/>
<circle cx="162" cy="210" r="10" fill="#B2EBF2" opacity="0.4"/>
<path d="M158 220 C162 218 168 214 170 208" stroke="url(#mFur)" stroke-width="9" stroke-linecap="round" fill="none"/>

<!-- body -->
<ellipse cx="120" cy="222" rx="${bRx.toStringAsFixed(0)}" ry="${bRy.toStringAsFixed(0)}" fill="url(#mBody)"/>
<!-- body pompom texture -->
<circle cx="96" cy="214" r="10" fill="#B2EBF2" opacity="0.5"/>
<circle cx="112" cy="207" r="9" fill="#B2EBF2" opacity="0.4"/>
<circle cx="130" cy="207" r="9" fill="#B2EBF2" opacity="0.4"/>
<circle cx="146" cy="214" r="10" fill="#B2EBF2" opacity="0.5"/>
<ellipse cx="120" cy="230" rx="30" ry="20" fill="white" opacity="0.38"/>

<!-- ears — round poodle pompoms -->
<circle cx="50" cy="96" r="35" fill="url(#mEar)"/>
<circle cx="50" cy="90" r="22" fill="#B2EBF2" opacity="0.5"/>
<circle cx="42" cy="84" r="12" fill="#E0FFFF" opacity="0.55"/>
<circle cx="60" cy="82" r="11" fill="#E0FFFF" opacity="0.48"/>
<circle cx="190" cy="96" r="35" fill="url(#mEar)"/>
<circle cx="190" cy="90" r="22" fill="#B2EBF2" opacity="0.5"/>
<circle cx="182" cy="82" r="11" fill="#E0FFFF" opacity="0.48"/>
<circle cx="200" cy="84" r="12" fill="#E0FFFF" opacity="0.55"/>

<!-- head -->
<ellipse cx="121" cy="103" rx="${(hRx+1.5).toStringAsFixed(0)}" ry="${(hRy+1.5).toStringAsFixed(0)}" fill="#00BCD4" opacity="0.14"/>
<ellipse cx="120" cy="102" rx="${hRx.toStringAsFixed(0)}" ry="${hRy.toStringAsFixed(0)}" fill="url(#mFur)"/>
<!-- head pompom texture bubbles -->
<circle cx="80" cy="66" r="13" fill="#B2EBF2" opacity="0.35"/>
<circle cx="100" cy="54" r="11" fill="#B2EBF2" opacity="0.3"/>
<circle cx="140" cy="54" r="11" fill="#B2EBF2" opacity="0.3"/>
<circle cx="160" cy="66" r="13" fill="#B2EBF2" opacity="0.35"/>

<ellipse cx="92" cy="72" rx="24" ry="16" fill="white" opacity="0.22"/>

<!-- blush -->
<ellipse cx="68" cy="118" rx="23" ry="14" fill="#4DD0E1" opacity="0.35"/>
<ellipse cx="172" cy="118" rx="23" ry="14" fill="#4DD0E1" opacity="0.35"/>

<!-- eyes -->
${_eye(87, 98, 'mIris', '#001820', scale: eyeSc)}
${_eye(153, 98, 'mIris', '#001820', scale: eyeSc)}
$evo

<!-- eyebrows -->
<path d="M68 77 C76 68 98 67 110 73" stroke="#00697A" stroke-width="3" stroke-linecap="round" fill="none"/>
<path d="M130 73 C142 67 164 68 172 77" stroke="#00697A" stroke-width="3" stroke-linecap="round" fill="none"/>

<!-- nose — small heart -->
<path d="M114 128 C114 124 120 121 120 126 C120 121 126 124 126 128 C126 133 120 137 120 137 C120 137 114 133 114 128 Z" fill="#006064"/>
<ellipse cx="117" cy="125" rx="2.8" ry="2" fill="white" opacity="0.65"/>

<!-- mouth -->
<path d="M111 141 C115 148 119 146 120 141 C121 146 125 148 129 141" stroke="#004D55" stroke-width="2.2" stroke-linecap="round" fill="none"/>

<!-- collar -->
<rect x="93" y="164" width="54" height="14" rx="7" fill="#006064"/>
<rect x="93" y="165" width="54" height="5" rx="2.5" fill="#4DD0E1" opacity="0.55"/>
<ellipse cx="120" cy="171" rx="9" ry="8" fill="#00E5FF"/>
<ellipse cx="118" cy="169" rx="3.5" ry="2.5" fill="white" opacity="0.78"/>

<!-- paws — pompom style -->
<circle cx="88" cy="254" r="18" fill="url(#mFur)"/>
<circle cx="82" cy="247" r="10" fill="#B2EBF2" opacity="0.5"/>
<circle cx="152" cy="254" r="18" fill="url(#mFur)"/>
<circle cx="158" cy="247" r="10" fill="#B2EBF2" opacity="0.5"/>

$acc

<ellipse cx="34" cy="68" rx="6" ry="9" fill="#4DD0E1" opacity="0.75"/>
<ellipse cx="34" cy="66" rx="2.8" ry="3.5" fill="white" opacity="0.85"/>
<ellipse cx="204" cy="62" rx="5" ry="8" fill="#4DD0E1" opacity="0.72"/>
<ellipse cx="204" cy="60" rx="2.3" ry="3" fill="white" opacity="0.85"/>
<circle cx="30" cy="140" r="3.5" fill="#80DEEA" opacity="0.7"/>
<circle cx="210" cy="134" r="3" fill="#80DEEA" opacity="0.7"/>
</svg>''';
  }

  static String _mizuAcc(int stage) {
    switch (stage) {
      case 1: case 2: return '''
<ellipse cx="120" cy="35" rx="7" ry="10" fill="#00BCD4"/>
<ellipse cx="120" cy="32" rx="3" ry="4.5" fill="#E0FFFF"/>
<ellipse cx="119" cy="30" rx="1.3" ry="1.8" fill="white" opacity="0.9"/>''';
      case 3: case 4: return '''
<g transform="translate(120,33)">
  <ellipse cx="0" cy="-11" rx="6.5" ry="4.5" fill="#80DEEA" transform="rotate(0)"/>
  <ellipse cx="0" cy="-11" rx="6.5" ry="4.5" fill="#4DD0E1" transform="rotate(60)"/>
  <ellipse cx="0" cy="-11" rx="6.5" ry="4.5" fill="#80DEEA" transform="rotate(120)"/>
  <ellipse cx="0" cy="-11" rx="6.5" ry="4.5" fill="#4DD0E1" transform="rotate(180)"/>
  <ellipse cx="0" cy="-11" rx="6.5" ry="4.5" fill="#80DEEA" transform="rotate(240)"/>
  <ellipse cx="0" cy="-11" rx="6.5" ry="4.5" fill="#4DD0E1" transform="rotate(300)"/>
  <circle cx="0" cy="0" r="6" fill="#0097A7"/>
  <circle cx="0" cy="0" r="3" fill="#E0FFFF"/>
  <circle cx="-1" cy="-1" r="1.2" fill="white" opacity="0.95"/>
</g>''';
      case 5: case 6: return '''
<path d="M90 44 C96 33 108 27 120 27 C132 27 144 33 150 44 C144 48 132 52 120 52 C108 52 96 48 90 44 Z" fill="#00BCD4"/>
<path d="M90 44 C108 50 132 50 150 44 C144 48 132 52 120 52 C108 52 96 48 90 44 Z" fill="#006064"/>
<ellipse cx="120" cy="29" rx="7" ry="6" fill="#00E5FF"/>
<ellipse cx="120" cy="28" rx="3.5" ry="3" fill="white"/>
<ellipse cx="106" cy="38" rx="4" ry="3.5" fill="#00697A"/>
<ellipse cx="134" cy="38" rx="4" ry="3.5" fill="#00697A"/>''';
      default: return '''
<ellipse cx="120" cy="10" rx="52" ry="7" fill="#00BCD4" opacity="0.4"/>
<ellipse cx="120" cy="10" rx="52" ry="7" fill="none" stroke="#00E5FF" stroke-width="2.5" opacity="0.95"/>
<path d="M88 44 L92 32 L98 44 L106 26 L114 44 L120 22 L126 44 L134 26 L142 44 L148 32 L152 44 C148 48 134 52 120 52 C106 52 92 48 88 44 Z" fill="#00BCD4"/>
<path d="M88 44 C106 50 134 50 152 44 C148 48 134 52 120 52 C106 52 92 48 88 44 Z" fill="#003A40" opacity="0.7"/>
<ellipse cx="120" cy="26" rx="8" ry="7" fill="#00E5FF"/>
<ellipse cx="120" cy="25" rx="4" ry="3.5" fill="white"/>
<path d="M34 28 L35.5 22 L37 28 L43 29.5 L37 31 L35.5 37 L34 31 L28 29.5 Z" fill="#FFD700"/>
<path d="M197 24 L198 19 L199 24 L204 25 L199 26 L198 31 L197 26 L192 25 Z" fill="#FFD700"/>''';
    }
  }

  // ── KAZE — 초록 코기 ──────────────────────────────────────────────────────
  static String _kaze(int stage) {
    final sp = _sp(stage);
    final hRx = sp[1]; final hRy = sp[2];
    final eyeSc = sp[3];
    final bRx = sp[4]; final bRy = sp[5];
    final evo = _evoOverlay(stage, '#81C784', '#69F0AE');
    final acc = _kazeAcc(stage);
    return '''<svg viewBox="0 0 240 280" xmlns="http://www.w3.org/2000/svg">
<defs>
  <radialGradient id="kFur" cx="40%" cy="28%" r="68%">
    <stop offset="0%" stop-color="#F1F8E9"/>
    <stop offset="38%" stop-color="#C8E6C9"/>
    <stop offset="72%" stop-color="#81C784"/>
    <stop offset="100%" stop-color="#388E3C"/>
  </radialGradient>
  <radialGradient id="kBody" cx="38%" cy="25%" r="72%">
    <stop offset="0%" stop-color="#E8F5E9"/>
    <stop offset="55%" stop-color="#A5D6A7"/>
    <stop offset="100%" stop-color="#4CAF50"/>
  </radialGradient>
  <radialGradient id="kEarIn" cx="50%" cy="40%" r="65%">
    <stop offset="0%" stop-color="#FFE0D0"/>
    <stop offset="100%" stop-color="#FF9966"/>
  </radialGradient>
  <radialGradient id="kCream" cx="50%" cy="40%" r="60%">
    <stop offset="0%" stop-color="#FFFFFF"/>
    <stop offset="70%" stop-color="#F1F8E9"/>
    <stop offset="100%" stop-color="#DCEDC8"/>
  </radialGradient>
  <radialGradient id="kIris" cx="30%" cy="20%" r="75%">
    <stop offset="0%" stop-color="#CCFF90"/>
    <stop offset="28%" stop-color="#66BB6A"/>
    <stop offset="62%" stop-color="#2E7D32"/>
    <stop offset="100%" stop-color="#0A2200"/>
  </radialGradient>
  <radialGradient id="kGlow" cx="50%" cy="45%" r="55%">
    <stop offset="0%" stop-color="#66BB6A" stop-opacity="0.32"/>
    <stop offset="100%" stop-color="#66BB6A" stop-opacity="0"/>
  </radialGradient>
</defs>

<ellipse cx="120" cy="152" rx="112" ry="118" fill="url(#kGlow)"/>
<ellipse cx="120" cy="268" rx="54" ry="6" fill="#2E5E30" opacity="0.18"/>

<!-- tail — corgi fluffy stub -->
<path d="M158 218 C170 208 178 198 176 188 C174 178 164 178 160 188 C156 198 156 212 158 218 Z" fill="url(#kFur)"/>
<ellipse cx="172" cy="190" rx="9" ry="8" fill="#F1F8E9" opacity="0.7"/>

<!-- body — corgi long-ish -->
<ellipse cx="120" cy="224" rx="${bRx.toStringAsFixed(0)}" ry="${(bRy-2).toStringAsFixed(0)}" fill="url(#kBody)"/>
<ellipse cx="108" cy="210" rx="26" ry="16" fill="#F1F8E9" opacity="0.3"/>
<ellipse cx="120" cy="230" rx="32" ry="22" fill="url(#kCream)" opacity="0.58"/>

<!-- ears — LARGE corgi bat ears -->
<path d="M38 78 C24 52 26 20 40 26 C54 32 70 62 74 86 Z" fill="url(#kFur)"/>
<path d="M42 78 C30 56 32 28 44 34 C56 40 68 68 70 84 Z" fill="url(#kEarIn)" opacity="0.72"/>
<path d="M202 78 C216 52 214 20 200 26 C186 32 170 62 166 86 Z" fill="url(#kFur)"/>
<path d="M198 78 C210 56 208 28 196 34 C184 40 172 68 170 84 Z" fill="url(#kEarIn)" opacity="0.72"/>

<!-- head -->
<ellipse cx="121" cy="103" rx="${(hRx+1.5).toStringAsFixed(0)}" ry="${(hRy+1.5).toStringAsFixed(0)}" fill="#388E3C" opacity="0.14"/>
<ellipse cx="120" cy="102" rx="${hRx.toStringAsFixed(0)}" ry="${hRy.toStringAsFixed(0)}" fill="url(#kFur)"/>

<!-- corgi cream muzzle (wider) -->
<ellipse cx="120" cy="124" rx="52" ry="36" fill="url(#kCream)" opacity="0.75"/>
<!-- corgi wide cheek puffs -->
<ellipse cx="72" cy="110" rx="28" ry="20" fill="#A5D6A7" opacity="0.42"/>
<ellipse cx="168" cy="110" rx="28" ry="20" fill="#A5D6A7" opacity="0.42"/>

<ellipse cx="92" cy="72" rx="24" ry="16" fill="white" opacity="0.2"/>

<!-- blush -->
<ellipse cx="68" cy="118" rx="24" ry="14" fill="#66BB6A" opacity="0.32"/>
<ellipse cx="172" cy="118" rx="24" ry="14" fill="#66BB6A" opacity="0.32"/>

<!-- eyes -->
${_eye(87, 98, 'kIris', '#0A2200', scale: eyeSc)}
${_eye(153, 98, 'kIris', '#0A2200', scale: eyeSc)}
$evo

<!-- eyebrows -->
<path d="M68 77 C76 68 98 67 110 73" stroke="#2E7D32" stroke-width="3" stroke-linecap="round" fill="none"/>
<path d="M130 73 C142 67 164 68 172 77" stroke="#2E7D32" stroke-width="3" stroke-linecap="round" fill="none"/>

<!-- nose — corgi dark oval -->
<ellipse cx="120" cy="128" rx="14" ry="9.5" fill="#1B3A00"/>
<ellipse cx="115" cy="125" rx="4.5" ry="3" fill="white" opacity="0.52"/>

<!-- mouth — corgi happy wide smile -->
<path d="M108 142 C114 152 119 150 120 144 C121 150 126 152 132 142" stroke="#1B2800" stroke-width="2.2" stroke-linecap="round" fill="none"/>

<!-- collar -->
<rect x="93" y="164" width="54" height="14" rx="7" fill="#2E7D32"/>
<rect x="93" y="165" width="54" height="5" rx="2.5" fill="#66BB6A" opacity="0.55"/>
<ellipse cx="120" cy="171" rx="9" ry="8" fill="#69F0AE"/>
<ellipse cx="118" cy="169" rx="3.5" ry="2.5" fill="white" opacity="0.78"/>

<!-- paws -->
<ellipse cx="88" cy="254" rx="23" ry="16" fill="url(#kFur)"/>
<ellipse cx="152" cy="254" rx="23" ry="16" fill="url(#kFur)"/>
<ellipse cx="79" cy="258" rx="6" ry="4.5" fill="#C8E6C9"/>
<ellipse cx="88" cy="261" rx="6" ry="4.5" fill="#C8E6C9"/>
<ellipse cx="97" cy="258" rx="6" ry="4.5" fill="#C8E6C9"/>
<ellipse cx="143" cy="258" rx="6" ry="4.5" fill="#C8E6C9"/>
<ellipse cx="152" cy="261" rx="6" ry="4.5" fill="#C8E6C9"/>
<ellipse cx="161" cy="258" rx="6" ry="4.5" fill="#C8E6C9"/>

$acc

<path d="M30 68 C26 60 30 52 38 56 C44 60 42 70 30 68 Z" fill="#81C784" opacity="0.75"/>
<path d="M36 68 L37.5 62 L39 68 L45 69.5 L39 71 L37.5 77 L36 71 L30 69.5 Z" fill="#4CAF50" opacity="0.75"/>
<path d="M202 62 C206 54 210 56 208 64 C206 70 198 70 202 62 Z" fill="#81C784" opacity="0.72"/>
<circle cx="30" cy="140" r="3.5" fill="#A5D6A7" opacity="0.7"/>
<circle cx="210" cy="134" r="3" fill="#A5D6A7" opacity="0.7"/>
</svg>''';
  }

  static String _kazeAcc(int stage) {
    switch (stage) {
      case 1: case 2: return '''
<path d="M112 38 C108 28 114 20 122 24 C130 20 136 28 132 38 C128 44 112 44 112 38 Z" fill="#4CAF50"/>
<path d="M122 24 C124 18 122 30 122 38" stroke="#2E7D32" stroke-width="2" stroke-linecap="round" fill="none"/>
<ellipse cx="122" cy="38" rx="6" ry="4" fill="#2E7D32"/>
<ellipse cx="121" cy="37" rx="2.5" ry="1.8" fill="#A5D6A7" opacity="0.8"/>''';
      case 3: case 4: return '''
<g transform="translate(120,33)">
  <ellipse cx="0" cy="-12" rx="7" ry="4.5" fill="#C8E6C9" transform="rotate(0)"/>
  <ellipse cx="0" cy="-12" rx="7" ry="4.5" fill="#81C784" transform="rotate(60)"/>
  <ellipse cx="0" cy="-12" rx="7" ry="4.5" fill="#A5D6A7" transform="rotate(120)"/>
  <ellipse cx="0" cy="-12" rx="7" ry="4.5" fill="#66BB6A" transform="rotate(180)"/>
  <ellipse cx="0" cy="-12" rx="7" ry="4.5" fill="#A5D6A7" transform="rotate(240)"/>
  <ellipse cx="0" cy="-12" rx="7" ry="4.5" fill="#81C784" transform="rotate(300)"/>
  <circle cx="0" cy="0" r="6.5" fill="#2E7D32"/>
  <circle cx="0" cy="0" r="3.2" fill="#C8E6C9"/>
  <circle cx="-1" cy="-1" r="1.3" fill="white" opacity="0.95"/>
</g>''';
      case 5: case 6: return '''
<path d="M90 44 C96 33 108 27 120 27 C132 27 144 33 150 44 C144 48 132 52 120 52 C108 52 96 48 90 44 Z" fill="#4CAF50"/>
<path d="M90 44 C108 50 132 50 150 44 C144 48 132 52 120 52 C108 52 96 48 90 44 Z" fill="#2E7D32"/>
<ellipse cx="120" cy="29" rx="7" ry="6" fill="#69F0AE"/>
<ellipse cx="120" cy="28" rx="3.5" ry="3" fill="white"/>
<ellipse cx="106" cy="38" rx="4" ry="3.5" fill="#2E7D32"/>
<ellipse cx="134" cy="38" rx="4" ry="3.5" fill="#2E7D32"/>''';
      default: return '''
<ellipse cx="120" cy="10" rx="52" ry="7" fill="#4CAF50" opacity="0.4"/>
<ellipse cx="120" cy="10" rx="52" ry="7" fill="none" stroke="#69F0AE" stroke-width="2.5" opacity="0.95"/>
<path d="M88 44 L92 32 L98 44 L106 26 L114 44 L120 22 L126 44 L134 26 L142 44 L148 32 L152 44 C148 48 134 52 120 52 C106 52 92 48 88 44 Z" fill="#4CAF50"/>
<path d="M88 44 C106 50 134 50 152 44 C148 48 134 52 120 52 C106 52 92 48 88 44 Z" fill="#1B5E20" opacity="0.7"/>
<ellipse cx="120" cy="26" rx="8" ry="7" fill="#FFD700"/>
<ellipse cx="120" cy="25" rx="4" ry="3.5" fill="white"/>
<path d="M34 28 L35.5 22 L37 28 L43 29.5 L37 31 L35.5 37 L34 31 L28 29.5 Z" fill="#FFD700"/>
<path d="M197 24 L198 19 L199 24 L204 25 L199 26 L198 31 L197 26 L192 25 Z" fill="#FFD700"/>''';
    }
  }
}
