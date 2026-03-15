// Home background illustrations — meditation app scenes
// viewBox: 390×320  (fills character stage area)
// Free: 4 time-of-day auto backgrounds
// Premium: 8 purchasable skin backgrounds

class BackgroundSvgData {
  // ── time-of-day auto selection ──────────────────────────────────────────
  static String getTimeBackground() {
    final h = DateTime.now().hour;
    if (h >= 5  && h < 11) return morning;
    if (h >= 11 && h < 17) return afternoon;
    if (h >= 17 && h < 21) return evening;
    return night;
  }

  // ── all background IDs (free + premium) ─────────────────────────────────
  static const Map<String, String> all = {
    'morning':   '🌅 Morning Bloom',
    'afternoon': '☀️ Sunny Meadow',
    'evening':   '🌇 Golden Hour',
    'night':     '🌙 Starry Night',
    // premium
    'ocean':     '🌊 Ocean Paradise',
    'space':     '🌌 Cosmic Dream',
    'autumn':    '🍂 Autumn Forest',
    'snow':      '❄️ Winter Peace',
    'sakura':    '🌸 Sakura Peak',
    'rainbow':   '🌈 Rainbow Cloud',
    'temple':    '🏯 Zen Temple',
    'enchanted': '🌿 Enchanted Grove',
  };

  static const Set<String> freeIds = {'morning', 'afternoon', 'evening', 'night'};

  static String get(String id) {
    switch (id) {
      case 'morning':   return morning;
      case 'afternoon': return afternoon;
      case 'evening':   return evening;
      case 'ocean':     return ocean;
      case 'space':     return space;
      case 'autumn':    return autumn;
      case 'snow':      return snow;
      case 'sakura':    return sakura;
      case 'rainbow':   return rainbow;
      case 'temple':    return temple;
      case 'enchanted': return enchanted;
      default:          return night;
    }
  }

  // ═══════════════════════════════════════════════════════════════════════
  // FREE — 시간대별 배경
  // ═══════════════════════════════════════════════════════════════════════

  static const String morning = '''<svg viewBox="0 0 390 320" xmlns="http://www.w3.org/2000/svg">
<defs>
  <linearGradient id="mSky" x1="0" y1="0" x2="0" y2="1">
    <stop offset="0%"   stop-color="#E8D5F5"/>
    <stop offset="35%"  stop-color="#FFCDE0"/>
    <stop offset="70%"  stop-color="#FFE8CC"/>
    <stop offset="100%" stop-color="#FFF5E0"/>
  </linearGradient>
  <radialGradient id="mSun" cx="50%" cy="50%" r="50%">
    <stop offset="0%"   stop-color="#FFEE88" stop-opacity="1"/>
    <stop offset="60%"  stop-color="#FFD700" stop-opacity="0.6"/>
    <stop offset="100%" stop-color="#FFB300" stop-opacity="0"/>
  </radialGradient>
  <radialGradient id="mGround" cx="50%" cy="0%" r="100%">
    <stop offset="0%"   stop-color="#C8F0B0"/>
    <stop offset="100%" stop-color="#A8D898"/>
  </radialGradient>
  <radialGradient id="mPlatform" cx="50%" cy="30%" r="60%">
    <stop offset="0%"   stop-color="#F0FFF0"/>
    <stop offset="100%" stop-color="#B8E0B0"/>
  </radialGradient>
</defs>

<!-- Sky -->
<rect width="390" height="320" fill="url(#mSky)"/>

<!-- Sun glow -->
<circle cx="195" cy="80" r="60" fill="url(#mSun)" opacity="0.7"/>
<circle cx="195" cy="80" r="36" fill="#FFEE88" opacity="0.55"/>
<circle cx="195" cy="80" r="22" fill="#FFF5AA" opacity="0.8"/>

<!-- Sun rays -->
<g opacity="0.28" stroke="#FFD700" stroke-linecap="round">
  <line x1="195" y1="34" x2="195" y2="18" stroke-width="3.5"/>
  <line x1="228" y1="47" x2="240" y2="35" stroke-width="3"/>
  <line x1="241" y1="80" x2="258" y2="80" stroke-width="3"/>
  <line x1="228" y1="113" x2="240" y2="125" stroke-width="3"/>
  <line x1="162" y1="47" x2="150" y2="35" stroke-width="3"/>
  <line x1="149" y1="80" x2="132" y2="80" stroke-width="3"/>
  <line x1="162" y1="113" x2="150" y2="125" stroke-width="3"/>
</g>

<!-- Soft clouds -->
<g opacity="0.82">
  <ellipse cx="68"  cy="72"  rx="44" ry="22" fill="white"/>
  <ellipse cx="44"  cy="78"  rx="28" ry="18" fill="white"/>
  <ellipse cx="92"  cy="78"  rx="32" ry="16" fill="white"/>
  <ellipse cx="68"  cy="82"  rx="48" ry="14" fill="white"/>

  <ellipse cx="312" cy="58"  rx="50" ry="24" fill="white"/>
  <ellipse cx="284" cy="65"  rx="32" ry="18" fill="white"/>
  <ellipse cx="338" cy="65"  rx="36" ry="18" fill="white"/>
  <ellipse cx="312" cy="70"  rx="54" ry="14" fill="white"/>

  <ellipse cx="168" cy="42"  rx="30" ry="14" fill="white" opacity="0.7"/>
  <ellipse cx="148" cy="47"  rx="20" ry="11" fill="white" opacity="0.7"/>
  <ellipse cx="188" cy="47"  rx="22" ry="11" fill="white" opacity="0.7"/>
</g>

<!-- Far hills -->
<path d="M0 240 C60 200 130 190 195 210 C260 190 330 200 390 240 L390 320 L0 320 Z"
      fill="#C2E8A8" opacity="0.6"/>
<path d="M0 260 C80 230 160 220 220 235 C280 220 340 230 390 260 L390 320 L0 320 Z"
      fill="#B0D896"/>

<!-- Cherry blossom tree — left -->
<line x1="55" y1="320" x2="55" y2="175" stroke="#8B6044" stroke-width="10" stroke-linecap="round"/>
<line x1="55" y1="220" x2="22" y2="180" stroke="#8B6044" stroke-width="6" stroke-linecap="round"/>
<line x1="55" y1="210" x2="88" y2="172" stroke="#8B6044" stroke-width="6" stroke-linecap="round"/>
<!-- blossom clusters -->
<circle cx="55" cy="168" r="36" fill="#FFB3C8" opacity="0.85"/>
<circle cx="22" cy="172" r="26" fill="#FF94BE" opacity="0.8"/>
<circle cx="88" cy="165" r="28" fill="#FFB3C8" opacity="0.82"/>
<circle cx="42" cy="148" r="20" fill="#FF80AB" opacity="0.75"/>
<circle cx="70" cy="145" r="22" fill="#FFB3C8" opacity="0.8"/>
<circle cx="55" cy="138" r="18" fill="#FF94BE" opacity="0.7"/>
<!-- blossom inner white -->
<circle cx="55" cy="168" r="26" fill="white"   opacity="0.22"/>
<circle cx="22" cy="172" r="18" fill="white"   opacity="0.22"/>
<circle cx="88" cy="165" r="20" fill="white"   opacity="0.22"/>

<!-- Small tree — right -->
<line x1="340" y1="320" x2="340" y2="195" stroke="#8B6044" stroke-width="8" stroke-linecap="round"/>
<line x1="340" y1="235" x2="312" y2="200" stroke="#8B6044" stroke-width="5" stroke-linecap="round"/>
<line x1="340" y1="225" x2="368" y2="192" stroke="#8B6044" stroke-width="5" stroke-linecap="round"/>
<circle cx="340" cy="188" r="30" fill="#FFB3C8" opacity="0.82"/>
<circle cx="314" cy="194" r="22" fill="#FF94BE" opacity="0.78"/>
<circle cx="366" cy="186" r="24" fill="#FFB3C8" opacity="0.8"/>
<circle cx="340" cy="172" r="16" fill="#FF80AB" opacity="0.72"/>

<!-- Ground strip -->
<ellipse cx="195" cy="290" rx="195" ry="30" fill="#A8D888" opacity="0.8"/>
<rect x="0" y="290" width="390" height="30" fill="#A0D080"/>

<!-- Flowers on ground -->
<g opacity="0.85">
  <circle cx="110" cy="287" r="5" fill="#FF94BE"/>
  <circle cx="110" cy="287" r="2.5" fill="#FFE0F0"/>
  <circle cx="140" cy="292" r="4" fill="#FFD700"/>
  <circle cx="140" cy="292" r="2" fill="white"/>
  <circle cx="260" cy="290" r="5" fill="#FF94BE"/>
  <circle cx="260" cy="290" r="2.5" fill="#FFE0F0"/>
  <circle cx="290" cy="285" r="4" fill="#FFD700"/>
  <circle cx="290" cy="285" r="2" fill="white"/>
</g>

<!-- Meditation platform -->
<ellipse cx="195" cy="295" rx="70" ry="14" fill="#8BC870" opacity="0.5"/>
<ellipse cx="195" cy="288" rx="68" ry="22" fill="url(#mPlatform)"/>
<ellipse cx="195" cy="284" rx="60" ry="16" fill="#D8F5C8" opacity="0.6"/>
<ellipse cx="183" cy="280" rx="20" ry="5" fill="white" opacity="0.35"/>
<!-- moss dots on platform -->
<circle cx="145" cy="290" r="5" fill="#90C870" opacity="0.6"/>
<circle cx="160" cy="294" r="4" fill="#A8D888" opacity="0.5"/>
<circle cx="242" cy="292" r="5" fill="#90C870" opacity="0.6"/>
<circle cx="228" cy="295" r="3" fill="#A8D888" opacity="0.5"/>

<!-- Falling petals -->
<g fill="#FFB3C8" opacity="0.7">
  <ellipse cx="132" cy="140" rx="5" ry="3" transform="rotate(-20 132 140)"/>
  <ellipse cx="88"  cy="190" rx="4" ry="2.5" transform="rotate(15 88 190)"/>
  <ellipse cx="168" cy="110" rx="4" ry="2.5" transform="rotate(-35 168 110)"/>
  <ellipse cx="248" cy="155" rx="5" ry="3" transform="rotate(25 248 155)"/>
  <ellipse cx="310" cy="130" rx="4" ry="2.5" transform="rotate(-10 310 130)"/>
  <ellipse cx="344" cy="175" rx="4" ry="2.5" transform="rotate(40 344 175)"/>
  <ellipse cx="280" cy="100" rx="3" ry="2" transform="rotate(-28 280 100)"/>
</g>

<!-- Morning birds (tiny) -->
<g fill="none" stroke="#8B6044" stroke-width="1.5" stroke-linecap="round">
  <path d="M142 62 C145 58 148 62"/>
  <path d="M155 55 C158 51 161 55"/>
  <path d="M236 68 C239 64 242 68"/>
  <path d="M252 58 C255 54 258 58"/>
</g>
</svg>''';

  static const String afternoon = '''<svg viewBox="0 0 390 320" xmlns="http://www.w3.org/2000/svg">
<defs>
  <linearGradient id="aSky" x1="0" y1="0" x2="0" y2="1">
    <stop offset="0%"   stop-color="#87CEEB"/>
    <stop offset="50%"  stop-color="#B0DFF8"/>
    <stop offset="100%" stop-color="#DCF0FF"/>
  </linearGradient>
  <radialGradient id="aSun" cx="50%" cy="50%" r="50%">
    <stop offset="0%"   stop-color="#FFEE44"/>
    <stop offset="100%" stop-color="#FFD700" stop-opacity="0"/>
  </radialGradient>
  <radialGradient id="aPlatform" cx="50%" cy="30%" r="60%">
    <stop offset="0%"   stop-color="#F5FFF0"/>
    <stop offset="100%" stop-color="#C0E8A0"/>
  </radialGradient>
</defs>

<!-- Sky -->
<rect width="390" height="320" fill="url(#aSky)"/>

<!-- Sun (high, bright) -->
<circle cx="310" cy="55" r="52" fill="url(#aSun)" opacity="0.6"/>
<circle cx="310" cy="55" r="30" fill="#FFEE44" opacity="0.7"/>
<circle cx="310" cy="55" r="18" fill="#FFF5AA" opacity="0.9"/>

<!-- Big fluffy clouds -->
<g opacity="0.93">
  <!-- Cloud 1 -->
  <ellipse cx="80"  cy="90"  rx="55" ry="28" fill="white"/>
  <ellipse cx="52"  cy="98"  rx="34" ry="22" fill="white"/>
  <ellipse cx="108" cy="96"  rx="38" ry="20" fill="white"/>
  <ellipse cx="80"  cy="104" rx="58" ry="16" fill="white"/>
  <ellipse cx="66"  cy="80"  rx="28" ry="22" fill="white"/>
  <ellipse cx="94"  cy="78"  rx="24" ry="20" fill="white"/>

  <!-- Cloud 2 -->
  <ellipse cx="230" cy="70"  rx="48" ry="24" fill="white"/>
  <ellipse cx="204" cy="78"  rx="30" ry="19" fill="white"/>
  <ellipse cx="256" cy="76"  rx="34" ry="18" fill="white"/>
  <ellipse cx="230" cy="82"  rx="52" ry="14" fill="white"/>
  <ellipse cx="218" cy="62"  rx="24" ry="18" fill="white"/>
  <ellipse cx="244" cy="60"  rx="20" ry="16" fill="white"/>

  <!-- Cloud shadow tints -->
  <ellipse cx="80"  cy="108" rx="50" ry="8"  fill="#D8EEFF" opacity="0.5"/>
  <ellipse cx="230" cy="85"  rx="44" ry="7"  fill="#D8EEFF" opacity="0.5"/>
</g>

<!-- Far hills -->
<path d="M0 250 C80 210 180 200 260 218 C320 200 370 215 390 250 L390 320 L0 320 Z"
      fill="#8FC870" opacity="0.55"/>
<path d="M0 268 C90 240 180 232 240 246 C300 232 360 242 390 268 L390 320 L0 320 Z"
      fill="#78B855"/>

<!-- Oak tree — left -->
<rect x="46" y="210" width="14" height="110" rx="5" fill="#6B4423"/>
<!-- trunk taper -->
<rect x="50" y="200" width="6" height="30" rx="3" fill="#6B4423"/>
<!-- foliage layers -->
<ellipse cx="53"  cy="210" rx="48" ry="38" fill="#4CAF50"/>
<ellipse cx="53"  cy="196" rx="40" ry="32" fill="#55C05A"/>
<ellipse cx="53"  cy="183" rx="30" ry="26" fill="#66BB6A"/>
<ellipse cx="40"  cy="205" rx="28" ry="22" fill="#4CAF50" opacity="0.8"/>
<ellipse cx="68"  cy="200" rx="26" ry="20" fill="#55C05A" opacity="0.8"/>
<!-- light patches -->
<ellipse cx="42"  cy="190" rx="14" ry="10" fill="#A5D6A7" opacity="0.45"/>
<ellipse cx="64"  cy="195" rx="12" ry="9"  fill="#A5D6A7" opacity="0.4"/>

<!-- Oak tree — right -->
<rect x="332" y="218" width="12" height="102" rx="4" fill="#6B4423"/>
<ellipse cx="338" cy="218" rx="42" ry="34" fill="#4CAF50"/>
<ellipse cx="338" cy="205" rx="34" ry="28" fill="#55C05A"/>
<ellipse cx="338" cy="194" rx="26" ry="22" fill="#66BB6A"/>
<ellipse cx="326" cy="212" rx="24" ry="19" fill="#4CAF50" opacity="0.8"/>
<ellipse cx="350" cy="208" rx="22" ry="17" fill="#55C05A" opacity="0.8"/>
<ellipse cx="326" cy="198" rx="12" ry="8"  fill="#A5D6A7" opacity="0.45"/>

<!-- Ground -->
<ellipse cx="195" cy="295" rx="195" ry="28" fill="#68A848" opacity="0.6"/>
<rect x="0" y="295" width="390" height="25" fill="#5A9838"/>

<!-- Wildflowers -->
<g>
  <!-- dandelions -->
  <circle cx="118" cy="291" r="6" fill="#FFD700"/>
  <circle cx="118" cy="291" r="3" fill="#FF8F00"/>
  <circle cx="152" cy="296" r="5" fill="#FFD700"/>
  <circle cx="152" cy="296" r="2.5" fill="#FF8F00"/>
  <!-- lavender -->
  <ellipse cx="240" cy="289" rx="3" ry="6" fill="#9C7FC0"/>
  <ellipse cx="245" cy="292" rx="3" ry="5" fill="#B39DDB"/>
  <!-- daisies -->
  <circle cx="275" cy="294" r="5" fill="white"/>
  <circle cx="275" cy="294" r="2.5" fill="#FFD700"/>
  <circle cx="302" cy="290" r="4.5" fill="white"/>
  <circle cx="302" cy="290" r="2" fill="#FFD700"/>
</g>

<!-- Meditation platform — mossy stone -->
<ellipse cx="195" cy="300" rx="72" ry="15" fill="#4A8030" opacity="0.45"/>
<ellipse cx="195" cy="292" rx="70" ry="22" fill="url(#aPlatform)"/>
<ellipse cx="195" cy="287" rx="62" ry="15" fill="#E0F5D0" opacity="0.55"/>
<!-- stone texture -->
<path d="M140 290 C155 285 175 287 195 286 C215 287 238 285 250 290"
      stroke="#A8D090" stroke-width="2" fill="none" opacity="0.6"/>
<ellipse cx="180" cy="283" rx="18" ry="4" fill="white" opacity="0.3"/>
<!-- small mushrooms -->
<ellipse cx="138" cy="292" rx="7" ry="3" fill="#FF7043" opacity="0.7"/>
<ellipse cx="138" cy="291" rx="5" ry="4" fill="#FF8A65" opacity="0.8"/>
<ellipse cx="252" cy="290" rx="6" ry="3" fill="#FF7043" opacity="0.7"/>
<ellipse cx="252" cy="289" rx="4" ry="3.5" fill="#FF8A65" opacity="0.8"/>

<!-- Butterflies -->
<g opacity="0.75">
  <path d="M160 175 C155 168 148 170 152 176 C148 176 148 182 155 180 C155 184 160 186 162 180 C166 186 168 184 168 180 C172 182 172 176 168 176 C172 170 166 168 160 175 Z"
        fill="#FFD700"/>
  <circle cx="160" cy="175" r="2" fill="#E65100"/>

  <path d="M268 145 C263 138 256 140 260 146 C256 146 256 152 263 150 C263 154 268 156 270 150 C274 156 276 154 276 150 C280 152 280 146 276 146 C280 140 274 138 268 145 Z"
        fill="#FF94BE"/>
  <circle cx="268" cy="145" r="1.8" fill="#C2185B"/>
</g>
</svg>''';

  static const String evening = '''<svg viewBox="0 0 390 320" xmlns="http://www.w3.org/2000/svg">
<defs>
  <linearGradient id="eSky" x1="0" y1="0" x2="0" y2="1">
    <stop offset="0%"   stop-color="#1A1040"/>
    <stop offset="25%"  stop-color="#4A2070"/>
    <stop offset="55%"  stop-color="#C04060"/>
    <stop offset="78%"  stop-color="#F07030"/>
    <stop offset="100%" stop-color="#FFB040"/>
  </linearGradient>
  <radialGradient id="eSun" cx="50%" cy="50%" r="50%">
    <stop offset="0%"   stop-color="#FFE070"/>
    <stop offset="40%"  stop-color="#FF8030" stop-opacity="0.7"/>
    <stop offset="100%" stop-color="#FF4000" stop-opacity="0"/>
  </radialGradient>
  <radialGradient id="ePlatform" cx="50%" cy="30%" r="60%">
    <stop offset="0%"   stop-color="#FFE8C0"/>
    <stop offset="100%" stop-color="#C8904A"/>
  </radialGradient>
</defs>

<!-- Sky -->
<rect width="390" height="320" fill="url(#eSky)"/>

<!-- Setting sun + glow -->
<circle cx="195" cy="258" r="88" fill="url(#eSun)" opacity="0.55"/>
<circle cx="195" cy="258" r="44" fill="#FFE070" opacity="0.6"/>
<circle cx="195" cy="258" r="26" fill="#FFF5AA" opacity="0.75"/>

<!-- Light horizon band -->
<ellipse cx="195" cy="262" rx="195" ry="40" fill="#FFD060" opacity="0.3"/>

<!-- Evening clouds — purple-orange tinted -->
<g opacity="0.88">
  <ellipse cx="72"  cy="88"  rx="50" ry="22" fill="#C06080"/>
  <ellipse cx="46"  cy="96"  rx="30" ry="17" fill="#B05070"/>
  <ellipse cx="98"  cy="94"  rx="35" ry="16" fill="#C06080"/>
  <ellipse cx="72"  cy="100" rx="53" ry="13" fill="#D07090" opacity="0.9"/>

  <ellipse cx="318" cy="72"  rx="55" ry="24" fill="#904060"/>
  <ellipse cx="290" cy="80"  rx="34" ry="18" fill="#803555"/>
  <ellipse cx="346" cy="78"  rx="38" ry="17" fill="#904060"/>
  <ellipse cx="318" cy="84"  rx="58" ry="14" fill="#A05070" opacity="0.9"/>

  <!-- horizon clouds — warm lit -->
  <ellipse cx="120" cy="200" rx="60" ry="18" fill="#FF9040" opacity="0.5"/>
  <ellipse cx="290" cy="195" rx="52" ry="16" fill="#FF8830" opacity="0.45"/>
</g>

<!-- Stars just appearing -->
<g fill="white">
  <circle cx="44"  cy="24" r="1.5" opacity="0.7"/>
  <circle cx="92"  cy="16" r="1.2" opacity="0.6"/>
  <circle cx="138" cy="28" r="1.5" opacity="0.65"/>
  <circle cx="180" cy="14" r="1.2" opacity="0.55"/>
  <circle cx="222" cy="22" r="1.8" opacity="0.75"/>
  <circle cx="268" cy="12" r="1.2" opacity="0.6"/>
  <circle cx="314" cy="28" r="1.5" opacity="0.65"/>
  <circle cx="358" cy="18" r="1.2" opacity="0.55"/>
  <circle cx="62"  cy="42" r="1"   opacity="0.5"/>
  <circle cx="340" cy="46" r="1"   opacity="0.5"/>
</g>

<!-- Tree silhouettes — dark against sunset -->
<!-- Left tall tree -->
<rect x="50" y="155" width="12" height="165" rx="4" fill="#1A0A30"/>
<ellipse cx="56"  cy="160" rx="44" ry="38" fill="#1A0A30"/>
<ellipse cx="56"  cy="145" rx="36" ry="30" fill="#200C38"/>
<ellipse cx="56"  cy="132" rx="26" ry="24" fill="#2A1040"/>
<!-- orange rim light on left tree -->
<path d="M22 172 C28 162 44 155 56 152" stroke="#FF6020" stroke-width="2.5" stroke-linecap="round" fill="none" opacity="0.4"/>

<!-- Right tree -->
<rect x="332" y="165" width="10" height="155" rx="4" fill="#1A0A30"/>
<ellipse cx="337" cy="170" rx="38" ry="34" fill="#1A0A30"/>
<ellipse cx="337" cy="158" rx="30" ry="26" fill="#200C38"/>
<ellipse cx="337" cy="147" rx="22" ry="20" fill="#2A1040"/>
<path d="M368 178 C362 168 348 162 337 159" stroke="#FF6020" stroke-width="2" stroke-linecap="round" fill="none" opacity="0.4"/>

<!-- Ground -->
<path d="M0 268 C80 250 180 242 250 256 C310 242 370 250 390 268 L390 320 L0 320 Z"
      fill="#3A1A50" opacity="0.9"/>
<rect x="0" y="275" width="390" height="45" fill="#2A0E3A"/>

<!-- Fireflies -->
<g>
  <circle cx="120" cy="248" r="3.5" fill="#CCFF66" opacity="0.8"/>
  <circle cx="120" cy="248" r="6"   fill="#AAEE44" opacity="0.3"/>
  <circle cx="162" cy="260" r="3"   fill="#CCFF66" opacity="0.7"/>
  <circle cx="162" cy="260" r="5"   fill="#AAEE44" opacity="0.25"/>
  <circle cx="238" cy="252" r="3.5" fill="#CCFF66" opacity="0.8"/>
  <circle cx="238" cy="252" r="6"   fill="#AAEE44" opacity="0.3"/>
  <circle cx="278" cy="242" r="3"   fill="#BBFF55" opacity="0.65"/>
  <circle cx="278" cy="242" r="5"   fill="#AAEE44" opacity="0.25"/>
  <circle cx="96"  cy="238" r="2.5" fill="#CCFF66" opacity="0.6"/>
  <circle cx="308" cy="255" r="2.5" fill="#CCFF66" opacity="0.6"/>
</g>

<!-- Meditation platform — warm stone -->
<ellipse cx="195" cy="300" rx="72" ry="16" fill="#0A0418" opacity="0.6"/>
<ellipse cx="195" cy="292" rx="70" ry="22" fill="url(#ePlatform)"/>
<ellipse cx="195" cy="287" rx="60" ry="14" fill="#FFE0A0" opacity="0.4"/>
<!-- warm glow on platform from fireflies -->
<ellipse cx="195" cy="290" rx="52" ry="10" fill="#CCFF66" opacity="0.08"/>
<ellipse cx="180" cy="284" rx="18" ry="4"  fill="white" opacity="0.15"/>
</svg>''';

  static const String night = '''<svg viewBox="0 0 390 320" xmlns="http://www.w3.org/2000/svg">
<defs>
  <linearGradient id="nSky" x1="0" y1="0" x2="0" y2="1">
    <stop offset="0%"   stop-color="#060418"/>
    <stop offset="40%"  stop-color="#0C0830"/>
    <stop offset="75%"  stop-color="#18104A"/>
    <stop offset="100%" stop-color="#201458"/>
  </linearGradient>
  <radialGradient id="nMoon" cx="50%" cy="50%" r="50%">
    <stop offset="0%"   stop-color="#FFFFF0"/>
    <stop offset="60%"  stop-color="#FFF8D0" stop-opacity="0.8"/>
    <stop offset="100%" stop-color="#FFE090" stop-opacity="0"/>
  </radialGradient>
  <radialGradient id="nPlatform" cx="50%" cy="30%" r="60%">
    <stop offset="0%"   stop-color="#D0C8F8"/>
    <stop offset="100%" stop-color="#6858B8"/>
  </radialGradient>
  <radialGradient id="nMoonGlow" cx="50%" cy="50%" r="50%">
    <stop offset="0%"   stop-color="#FFF8D0" stop-opacity="0.3"/>
    <stop offset="100%" stop-color="#FFF8D0" stop-opacity="0"/>
  </radialGradient>
</defs>

<!-- Sky -->
<rect width="390" height="320" fill="url(#nSky)"/>

<!-- Milky way band -->
<path d="M0 40 C100 20 200 60 320 30 L390 50 L390 80 C270 60 150 100 20 80 Z"
      fill="white" opacity="0.04"/>

<!-- Stars — many -->
<g fill="white">
  <!-- bright stars -->
  <circle cx="38"  cy="18"  r="2"   opacity="0.9"/>
  <circle cx="72"  cy="36"  r="1.5" opacity="0.8"/>
  <circle cx="112" cy="14"  r="2.2" opacity="0.95"/>
  <circle cx="148" cy="32"  r="1.8" opacity="0.85"/>
  <circle cx="188" cy="10"  r="1.5" opacity="0.8"/>
  <circle cx="222" cy="40"  r="2"   opacity="0.9"/>
  <circle cx="258" cy="16"  r="2.5" opacity="0.95"/>
  <circle cx="294" cy="34"  r="1.5" opacity="0.8"/>
  <circle cx="330" cy="12"  r="2"   opacity="0.9"/>
  <circle cx="366" cy="28"  r="1.8" opacity="0.85"/>
  <!-- medium stars -->
  <circle cx="55"  cy="58"  r="1.2" opacity="0.65"/>
  <circle cx="88"  cy="72"  r="1"   opacity="0.6"/>
  <circle cx="130" cy="52"  r="1.3" opacity="0.7"/>
  <circle cx="168" cy="68"  r="1"   opacity="0.6"/>
  <circle cx="210" cy="54"  r="1.2" opacity="0.65"/>
  <circle cx="244" cy="72"  r="1.3" opacity="0.7"/>
  <circle cx="278" cy="48"  r="1"   opacity="0.6"/>
  <circle cx="318" cy="66"  r="1.2" opacity="0.65"/>
  <circle cx="352" cy="50"  r="1"   opacity="0.6"/>
  <circle cx="28"  cy="86"  r="1"   opacity="0.55"/>
  <circle cx="370" cy="82"  r="1"   opacity="0.55"/>
  <!-- small stars sprinkled -->
  <circle cx="44"  cy="100" r="0.8" opacity="0.5"/>
  <circle cx="104" cy="90"  r="0.8" opacity="0.5"/>
  <circle cx="160" cy="105" r="0.8" opacity="0.5"/>
  <circle cx="200" cy="88"  r="0.8" opacity="0.5"/>
  <circle cx="248" cy="102" r="0.8" opacity="0.5"/>
  <circle cx="300" cy="88"  r="0.8" opacity="0.5"/>
  <circle cx="350" cy="96"  r="0.8" opacity="0.5"/>
</g>

<!-- Star twinkle shapes (4-point) -->
<g fill="white" opacity="0.7">
  <path d="M112 14 L113 11 L114 14 L117 15 L114 16 L113 19 L112 16 L109 15 Z"/>
  <path d="M258 16 L259.5 12.5 L261 16 L264.5 17.5 L261 19 L259.5 22.5 L258 19 L254.5 17.5 Z"/>
  <path d="M38 18 L39 15.5 L40 18 L42.5 19 L40 20 L39 22.5 L38 20 L35.5 19 Z"/>
</g>

<!-- Full moon + glow -->
<circle cx="300" cy="68" r="80" fill="url(#nMoonGlow)"/>
<circle cx="300" cy="68" r="44" fill="url(#nMoon)"/>
<circle cx="300" cy="68" r="36" fill="#FFFFEE" opacity="0.92"/>
<!-- moon surface details (subtle) -->
<circle cx="288" cy="58" r="7"  fill="#F0E8D0" opacity="0.3"/>
<circle cx="310" cy="72" r="5"  fill="#F0E8D0" opacity="0.25"/>
<circle cx="296" cy="78" r="4"  fill="#F0E8D0" opacity="0.2"/>
<circle cx="314" cy="56" r="3"  fill="#E8E0C8" opacity="0.2"/>
<!-- moon highlight -->
<circle cx="292" cy="54" r="10" fill="white"   opacity="0.2"/>

<!-- Night tree silhouettes — mysterious -->
<!-- Left pine tree -->
<rect x="54" y="220" width="8" height="100" rx="3" fill="#060215"/>
<path d="M58 230 L32 310 L84 310 Z" fill="#060215"/>
<path d="M58 206 L28 296 L88 296 Z" fill="#0A0428"/>
<path d="M58 182 L25 280 L91 280 Z" fill="#0C0430"/>
<path d="M58 160 L30 262 L86 262 Z" fill="#100838"/>
<!-- moonlit edge glow on left tree -->
<path d="M86 262 C90 250 90 230 84 210" stroke="#3030A0" stroke-width="2" fill="none" opacity="0.4"/>

<!-- Right pine -->
<rect x="332" y="225" width="7" height="95" rx="3" fill="#060215"/>
<path d="M335 234 L312 310 L358 310 Z" fill="#060215"/>
<path d="M335 210 L308 298 L362 298 Z" fill="#0A0428"/>
<path d="M335 188 L307 272 L363 272 Z" fill="#0C0430"/>
<path d="M335 168 L310 255 L360 255 Z" fill="#100838"/>
<!-- moonlit edge on right tree -->
<path d="M308 265 C304 252 304 232 310 212" stroke="#3030A0" stroke-width="1.5" fill="none" opacity="0.4"/>

<!-- Ground — deep purple -->
<path d="M0 272 C80 255 180 248 250 262 C320 248 370 258 390 272 L390 320 L0 320 Z"
      fill="#160A3A"/>
<rect x="0" y="278" width="390" height="42" fill="#100830"/>

<!-- Glowing mushrooms -->
<g>
  <ellipse cx="125" cy="284" rx="8"  ry="3.5" fill="#8A4FBB" opacity="0.6"/>
  <ellipse cx="125" cy="280" rx="7"  ry="9"   fill="#AA60DD"/>
  <ellipse cx="125" cy="277" rx="5"  ry="3"   fill="#D090FF" opacity="0.7"/>
  <circle  cx="125" cy="280" r="10"            fill="#AA60DD" opacity="0.12"/>

  <ellipse cx="268" cy="282" rx="7"  ry="3"   fill="#8A4FBB" opacity="0.6"/>
  <ellipse cx="268" cy="278" rx="6"  ry="8"   fill="#AA60DD"/>
  <ellipse cx="268" cy="275" rx="4"  ry="2.5" fill="#D090FF" opacity="0.7"/>
  <circle  cx="268" cy="278" r="8"             fill="#AA60DD" opacity="0.12"/>

  <!-- small mushroom -->
  <ellipse cx="155" cy="291" rx="5"  ry="2"   fill="#7040AA" opacity="0.6"/>
  <ellipse cx="155" cy="288" rx="4"  ry="6"   fill="#9050CC"/>
  <ellipse cx="155" cy="291" rx="5"  ry="2"   fill="#BB80FF" opacity="0.5"/>
</g>

<!-- Fireflies at night -->
<g>
  <circle cx="108" cy="252" r="4"   fill="#CCFF66" opacity="0.85"/>
  <circle cx="108" cy="252" r="8"   fill="#AAEE44" opacity="0.25"/>
  <circle cx="148" cy="266" r="3.5" fill="#CCFF66" opacity="0.8"/>
  <circle cx="148" cy="266" r="7"   fill="#AAEE44" opacity="0.22"/>
  <circle cx="252" cy="258" r="4"   fill="#CCFF66" opacity="0.85"/>
  <circle cx="252" cy="258" r="8"   fill="#AAEE44" opacity="0.25"/>
  <circle cx="292" cy="248" r="3"   fill="#BBFF55" opacity="0.7"/>
  <circle cx="292" cy="248" r="6"   fill="#AAEE44" opacity="0.22"/>
  <circle cx="82"  cy="242" r="2.5" fill="#CCFF66" opacity="0.65"/>
  <circle cx="320" cy="260" r="3"   fill="#CCFF66" opacity="0.7"/>
  <circle cx="170" cy="245" r="2.5" fill="#BBFF55" opacity="0.6"/>
  <circle cx="230" cy="270" r="2"   fill="#CCFF66" opacity="0.55"/>
</g>

<!-- Moonlight reflection on ground -->
<ellipse cx="300" cy="278" rx="60" ry="8" fill="#A090E0" opacity="0.12"/>

<!-- Meditation platform — moonlit stone -->
<ellipse cx="195" cy="300" rx="72" ry="16" fill="#060215" opacity="0.7"/>
<ellipse cx="195" cy="292" rx="70" ry="22" fill="url(#nPlatform)"/>
<ellipse cx="195" cy="287" rx="60" ry="14" fill="#A090D8" opacity="0.35"/>
<!-- moonlight shimmer on platform -->
<ellipse cx="183" cy="283" rx="20" ry="4"  fill="white" opacity="0.18"/>
<ellipse cx="195" cy="290" rx="50" ry="8"  fill="#8080C0" opacity="0.12"/>
</svg>''';

  // ═══════════════════════════════════════════════════════════════════════
  // PREMIUM — 구매 가능한 스킨 배경
  // ═══════════════════════════════════════════════════════════════════════

  static const String ocean = '''<svg viewBox="0 0 390 320" xmlns="http://www.w3.org/2000/svg">
<defs>
  <linearGradient id="oSky" x1="0" y1="0" x2="0" y2="1">
    <stop offset="0%"   stop-color="#006994"/>
    <stop offset="45%"  stop-color="#0099CC"/>
    <stop offset="75%"  stop-color="#33BBEE"/>
    <stop offset="100%" stop-color="#AAEEFF"/>
  </linearGradient>
  <linearGradient id="oWater" x1="0" y1="0" x2="0" y2="1">
    <stop offset="0%"   stop-color="#0088BB"/>
    <stop offset="100%" stop-color="#005588"/>
  </linearGradient>
  <radialGradient id="oPlatform" cx="50%" cy="30%" r="60%">
    <stop offset="0%"   stop-color="#E8FFFF"/>
    <stop offset="100%" stop-color="#80CCDD"/>
  </radialGradient>
</defs>
<rect width="390" height="320" fill="url(#oSky)"/>
<!-- Sun reflection horizon -->
<ellipse cx="195" cy="185" rx="195" ry="20" fill="#AADDFF" opacity="0.3"/>
<!-- Clouds -->
<g opacity="0.9">
  <ellipse cx="80"  cy="60" rx="50" ry="22" fill="white"/>
  <ellipse cx="56"  cy="68" rx="30" ry="17" fill="white"/>
  <ellipse cx="104" cy="67" rx="34" ry="16" fill="white"/>
  <ellipse cx="300" cy="48" rx="55" ry="24" fill="white"/>
  <ellipse cx="272" cy="56" rx="34" ry="18" fill="white"/>
  <ellipse cx="326" cy="55" rx="38" ry="17" fill="white"/>
</g>
<!-- Far islands -->
<ellipse cx="80"  cy="188" rx="55" ry="18" fill="#2E8B57" opacity="0.8"/>
<ellipse cx="310" cy="184" rx="48" ry="16" fill="#2E8B57" opacity="0.75"/>
<!-- Water -->
<path d="M0 198 C65 190 130 196 195 192 C260 188 325 194 390 198 L390 320 L0 320 Z"
      fill="url(#oWater)"/>
<!-- Water wave lines -->
<g stroke="#44AACC" stroke-width="1.5" fill="none" opacity="0.45">
  <path d="M20 218 C60 212 100 220 140 214 C180 208 220 218 260 212 C300 206 340 218 380 212"/>
  <path d="M0  234 C50 227 100 236 150 229 C200 222 250 234 300 227 C340 222 370 232 390 228"/>
  <path d="M10 252 C55 244 105 254 155 248 C205 242 255 254 305 248 C345 243 370 252 390 248"/>
</g>
<!-- Sea foam -->
<g fill="white" opacity="0.4">
  <ellipse cx="75"  cy="210" rx="22" ry="5"/>
  <ellipse cx="180" cy="225" rx="18" ry="4"/>
  <ellipse cx="290" cy="215" rx="20" ry="4.5"/>
  <ellipse cx="120" cy="240" rx="15" ry="3.5"/>
  <ellipse cx="258" cy="245" rx="16" ry="3.5"/>
</g>
<!-- Palm trees -->
<rect x="48"  y="165" width="8" height="55" rx="3" fill="#5D4037" transform="rotate(-5 48 165)"/>
<path d="M44 167 C20 148 15 125 30 122 C42 120 55 138 52 152 Z" fill="#388E3C"/>
<path d="M50 162 C35 135 38 110 52 110 C64 110 70 130 62 148 Z" fill="#43A047"/>
<path d="M54 165 C72 142 80 120 68 116 C58 112 46 132 50 148 Z" fill="#388E3C"/>
<!-- coconuts -->
<circle cx="50" cy="162" r="5" fill="#5D4037"/>
<circle cx="56" cy="165" r="4.5" fill="#6D4C41"/>

<rect x="340" y="162" width="7" height="52" rx="3" fill="#5D4037" transform="rotate(5 340 162)"/>
<path d="M344 164 C368 145 373 122 358 119 C346 117 333 135 337 149 Z" fill="#388E3C"/>
<path d="M338 160 C353 133 350 108 336 108 C324 108 318 128 326 144 Z" fill="#43A047"/>
<path d="M342 163 C324 140 316 118 328 114 C338 110 350 130 346 146 Z" fill="#388E3C"/>
<!-- Sand strip -->
<path d="M0 272 C80 262 160 258 220 264 C290 258 355 265 390 272 L390 320 L0 320 Z"
      fill="#F5DEB3"/>
<rect x="0" y="278" width="390" height="42" fill="#EDD090"/>
<!-- Seashells -->
<ellipse cx="140" cy="285" rx="8" ry="5" fill="#FFB3C8" opacity="0.8"/>
<ellipse cx="140" cy="285" rx="5" ry="3" fill="white" opacity="0.5"/>
<ellipse cx="256" cy="283" rx="7" ry="4.5" fill="#FF94BE" opacity="0.75"/>
<circle  cx="180" cy="290" r="5" fill="white" opacity="0.7"/>
<circle  cx="218" cy="287" r="4" fill="#FFCDE0" opacity="0.7"/>
<!-- Platform — sand/coral -->
<ellipse cx="195" cy="300" rx="72" ry="16" fill="#D4A050" opacity="0.5"/>
<ellipse cx="195" cy="292" rx="70" ry="22" fill="url(#oPlatform)"/>
<ellipse cx="195" cy="287" rx="60" ry="14" fill="#C8EEFF" opacity="0.4"/>
<ellipse cx="183" cy="283" rx="18" ry="4"  fill="white" opacity="0.3"/>
</svg>''';

  static const String space = '''<svg viewBox="0 0 390 320" xmlns="http://www.w3.org/2000/svg">
<defs>
  <linearGradient id="spSky" x1="0" y1="0" x2="0.3" y2="1">
    <stop offset="0%"   stop-color="#000010"/>
    <stop offset="40%"  stop-color="#080428"/>
    <stop offset="75%"  stop-color="#180840"/>
    <stop offset="100%" stop-color="#280C58"/>
  </linearGradient>
  <radialGradient id="spNebula1" cx="50%" cy="50%" r="50%">
    <stop offset="0%"   stop-color="#8020C0" stop-opacity="0.4"/>
    <stop offset="100%" stop-color="#4010A0" stop-opacity="0"/>
  </radialGradient>
  <radialGradient id="spNebula2" cx="50%" cy="50%" r="50%">
    <stop offset="0%"   stop-color="#0060FF" stop-opacity="0.3"/>
    <stop offset="100%" stop-color="#0030A0" stop-opacity="0"/>
  </radialGradient>
  <radialGradient id="spPlatform" cx="50%" cy="30%" r="60%">
    <stop offset="0%"   stop-color="#C0B0FF"/>
    <stop offset="100%" stop-color="#5040A0"/>
  </radialGradient>
</defs>
<rect width="390" height="320" fill="url(#spSky)"/>
<!-- Nebula clouds -->
<ellipse cx="100" cy="100" rx="110" ry="70" fill="url(#spNebula1)"/>
<ellipse cx="300" cy="80"  rx="100" ry="65" fill="url(#spNebula2)"/>
<ellipse cx="195" cy="150" rx="90"  ry="55" fill="#FF306080" opacity="0.12"/>
<!-- Stars -->
<g fill="white">
  <circle cx="22"  cy="12"  r="2.2" opacity="0.95"/>
  <circle cx="58"  cy="28"  r="1.5" opacity="0.8"/>
  <circle cx="88"  cy="8"   r="2.5" opacity="1"/>
  <circle cx="122" cy="22"  r="1.8" opacity="0.85"/>
  <circle cx="155" cy="6"   r="2"   opacity="0.9"/>
  <circle cx="192" cy="18"  r="1.5" opacity="0.8"/>
  <circle cx="225" cy="8"   r="2.2" opacity="0.92"/>
  <circle cx="258" cy="24"  r="1.8" opacity="0.85"/>
  <circle cx="292" cy="10"  r="2"   opacity="0.88"/>
  <circle cx="328" cy="20"  r="2.5" opacity="0.95"/>
  <circle cx="362" cy="8"   r="1.5" opacity="0.8"/>
  <circle cx="36"  cy="48"  r="1.2" opacity="0.65"/>
  <circle cx="70"  cy="60"  r="1"   opacity="0.55"/>
  <circle cx="108" cy="44"  r="1.3" opacity="0.7"/>
  <circle cx="142" cy="56"  r="1"   opacity="0.6"/>
  <circle cx="178" cy="40"  r="1.5" opacity="0.75"/>
  <circle cx="212" cy="58"  r="1.2" opacity="0.65"/>
  <circle cx="245" cy="42"  r="1"   opacity="0.6"/>
  <circle cx="280" cy="56"  r="1.3" opacity="0.68"/>
  <circle cx="315" cy="40"  r="1"   opacity="0.58"/>
  <circle cx="350" cy="52"  r="1.2" opacity="0.65"/>
  <circle cx="50"  cy="82"  r="0.9" opacity="0.5"/>
  <circle cx="130" cy="76"  r="0.9" opacity="0.5"/>
  <circle cx="210" cy="88"  r="0.9" opacity="0.5"/>
  <circle cx="290" cy="80"  r="0.9" opacity="0.5"/>
  <circle cx="370" cy="76"  r="0.9" opacity="0.5"/>
</g>
<!-- 4-point star twinkles -->
<g fill="white" opacity="0.85">
  <path d="M88 8 L89.5 4 L91 8 L95 9.5 L91 11 L89.5 15 L88 11 L84 9.5 Z"/>
  <path d="M225 8 L226.5 4.5 L228 8 L231.5 9.5 L228 11 L226.5 14.5 L225 11 L221.5 9.5 Z"/>
  <path d="M328 20 L329.5 16 L331 20 L335 21.5 L331 23 L329.5 27 L328 23 L324 21.5 Z"/>
</g>
<!-- Planets -->
<!-- Big planet -->
<circle cx="310" cy="88" r="42" fill="#6040A0" opacity="0.85"/>
<circle cx="310" cy="88" r="42" fill="none" stroke="#8060C0" stroke-width="1.5" opacity="0.5"/>
<!-- planet rings -->
<ellipse cx="310" cy="88" rx="62" ry="12" fill="none" stroke="#C090FF" stroke-width="3.5" opacity="0.55"/>
<ellipse cx="310" cy="88" rx="55" ry="9"  fill="none" stroke="#A070E0" stroke-width="2"   opacity="0.4"/>
<!-- planet surface detail -->
<path d="M280 80 C295 75 320 78 335 82" stroke="#8870C0" stroke-width="3" stroke-linecap="round" fill="none" opacity="0.5"/>
<path d="M278 92 C295 96 320 93 340 90" stroke="#7060B0" stroke-width="2.5" stroke-linecap="round" fill="none" opacity="0.4"/>
<circle cx="296" cy="75" r="8" fill="#7850B0" opacity="0.5"/>
<!-- Small moon -->
<circle cx="64"  cy="66"  r="22" fill="#C0B8E8" opacity="0.9"/>
<circle cx="57"  cy="60"  r="6"  fill="#B0A8D8" opacity="0.4"/>
<circle cx="70"  cy="72"  r="4"  fill="#B0A8D8" opacity="0.35"/>
<!-- Shooting star -->
<path d="M140 55 L200 38" stroke="white" stroke-width="2" stroke-linecap="round" opacity="0.7"/>
<circle cx="140" cy="55" r="3" fill="white" opacity="0.9"/>
<!-- Space ground / asteroid field -->
<path d="M0 268 C80 252 170 248 230 260 C300 250 365 258 390 268 L390 320 L0 320 Z"
      fill="#180838"/>
<rect x="0" y="274" width="390" height="46" fill="#100630"/>
<!-- Crater details on ground -->
<ellipse cx="110" cy="284" rx="18" ry="6" fill="none" stroke="#3020A0" stroke-width="1.5" opacity="0.5"/>
<ellipse cx="288" cy="280" rx="14" ry="5" fill="none" stroke="#3020A0" stroke-width="1.5" opacity="0.5"/>
<!-- Glowing crystals -->
<g>
  <path d="M138 278 L142 260 L146 278 Z" fill="#A060FF" opacity="0.8"/>
  <ellipse cx="142" cy="278" rx="6" ry="2.5" fill="#8040E0" opacity="0.7"/>
  <circle  cx="142" cy="270" r="5"           fill="#C090FF" opacity="0.3"/>
  <path d="M256 276 L260 258 L264 276 Z" fill="#60A0FF" opacity="0.8"/>
  <ellipse cx="260" cy="276" rx="5" ry="2" fill="#4080E0" opacity="0.7"/>
  <circle  cx="260" cy="268" r="5"          fill="#90C0FF" opacity="0.28"/>
</g>
<!-- Platform — glowing space stone -->
<ellipse cx="195" cy="300" rx="72" ry="16" fill="#080220" opacity="0.7"/>
<ellipse cx="195" cy="292" rx="70" ry="22" fill="url(#spPlatform)"/>
<ellipse cx="195" cy="287" rx="60" ry="14" fill="#8070D0" opacity="0.3"/>
<ellipse cx="183" cy="283" rx="20" ry="4"  fill="white" opacity="0.15"/>
<!-- starfield glow on platform -->
<ellipse cx="195" cy="290" rx="50" ry="8" fill="#A080FF" opacity="0.1"/>
</svg>''';

  // remaining premium backgrounds (shorter versions)
  static const String autumn = '''<svg viewBox="0 0 390 320" xmlns="http://www.w3.org/2000/svg">
<defs>
  <linearGradient id="auSky" x1="0" y1="0" x2="0" y2="1">
    <stop offset="0%"   stop-color="#5A3080"/>
    <stop offset="35%"  stop-color="#A04030"/>
    <stop offset="65%"  stop-color="#D06820"/>
    <stop offset="100%" stop-color="#E89040"/>
  </linearGradient>
  <radialGradient id="auPlatform" cx="50%" cy="30%" r="60%">
    <stop offset="0%"   stop-color="#FFF0D8"/>
    <stop offset="100%" stop-color="#C07030"/>
  </radialGradient>
</defs>
<rect width="390" height="320" fill="url(#auSky)"/>
<!-- Clouds -->
<ellipse cx="85"  cy="72" rx="52" ry="22" fill="#C05838" opacity="0.6"/>
<ellipse cx="60"  cy="80" rx="32" ry="17" fill="#B04830" opacity="0.6"/>
<ellipse cx="110" cy="78" rx="36" ry="16" fill="#C05838" opacity="0.6"/>
<ellipse cx="318" cy="58" rx="55" ry="23" fill="#904028" opacity="0.55"/>
<ellipse cx="292" cy="66" rx="34" ry="18" fill="#803020" opacity="0.55"/>
<!-- Far hills -->
<path d="M0 240 C80 210 180 205 260 220 C330 205 375 215 390 240 L390 320 L0 320 Z" fill="#603018" opacity="0.7"/>
<path d="M0 262 C90 242 190 236 250 250 C310 236 368 245 390 262 L390 320 L0 320 Z" fill="#804020"/>
<!-- Maple trees -->
<rect x="50"  y="165" width="12" height="155" rx="5" fill="#4A2010"/>
<ellipse cx="50"  cy="168" rx="50" ry="42" fill="#CC4400"/>
<ellipse cx="50"  cy="152" rx="42" ry="34" fill="#DD5500"/>
<ellipse cx="50"  cy="138" rx="32" ry="26" fill="#EE6600"/>
<ellipse cx="36"  cy="162" rx="28" ry="22" fill="#CC3300" opacity="0.85"/>
<ellipse cx="66"  cy="158" rx="26" ry="20" fill="#DD5500" opacity="0.85"/>
<!-- leaf highlights -->
<ellipse cx="40"  cy="148" rx="14" ry="9"  fill="#FF8C00" opacity="0.5"/>

<rect x="335" y="172" width="10" height="148" rx="4" fill="#4A2010"/>
<ellipse cx="340" cy="175" rx="44" ry="38" fill="#FF6600"/>
<ellipse cx="340" cy="161" rx="36" ry="30" fill="#DD4400"/>
<ellipse cx="340" cy="149" rx="28" ry="24" fill="#EE5500"/>
<ellipse cx="328" cy="168" rx="24" ry="19" fill="#CC3300" opacity="0.85"/>
<!-- Fallen leaves on ground -->
<g>
  <ellipse cx="110" cy="283" rx="7" ry="4" fill="#DD4400" opacity="0.8" transform="rotate(-20 110 283)"/>
  <ellipse cx="155" cy="290" rx="6" ry="3.5" fill="#FF6600" opacity="0.75" transform="rotate(15 155 290)"/>
  <ellipse cx="248" cy="286" rx="7" ry="4" fill="#CC3300" opacity="0.8" transform="rotate(30 248 286)"/>
  <ellipse cx="285" cy="292" rx="6" ry="3.5" fill="#FF8C00" opacity="0.75" transform="rotate(-10 285 292)"/>
  <ellipse cx="128" cy="295" rx="5" ry="3" fill="#EE5500" opacity="0.7" transform="rotate(25 128 295)"/>
  <ellipse cx="268" cy="295" rx="5.5" ry="3" fill="#DD4400" opacity="0.7" transform="rotate(-30 268 295)"/>
</g>
<!-- Ground -->
<rect x="0" y="285" width="390" height="35" fill="#5C2808"/>
<!-- Platform -->
<ellipse cx="195" cy="300" rx="72" ry="15" fill="#3A1805" opacity="0.5"/>
<ellipse cx="195" cy="292" rx="70" ry="22" fill="url(#auPlatform)"/>
<ellipse cx="195" cy="287" rx="60" ry="14" fill="#FFD090" opacity="0.35"/>
<ellipse cx="183" cy="283" rx="18" ry="4"  fill="white" opacity="0.25"/>
</svg>''';

  static const String snow = '''<svg viewBox="0 0 390 320" xmlns="http://www.w3.org/2000/svg">
<defs>
  <linearGradient id="snSky" x1="0" y1="0" x2="0" y2="1">
    <stop offset="0%"   stop-color="#B0C8E8"/>
    <stop offset="50%"  stop-color="#D8E8F5"/>
    <stop offset="100%" stop-color="#EEF4FF"/>
  </linearGradient>
  <radialGradient id="snPlatform" cx="50%" cy="30%" r="60%">
    <stop offset="0%"   stop-color="#FFFFFF"/>
    <stop offset="100%" stop-color="#B0C8E0"/>
  </radialGradient>
</defs>
<rect width="390" height="320" fill="url(#snSky)"/>
<!-- Snow clouds heavy -->
<g opacity="0.95">
  <ellipse cx="75"  cy="80"  rx="60" ry="28" fill="#D8E8F5"/>
  <ellipse cx="48"  cy="90"  rx="38" ry="22" fill="#E0EEFF"/>
  <ellipse cx="102" cy="87"  rx="42" ry="20" fill="#D8E8F5"/>
  <ellipse cx="75"  cy="96"  rx="64" ry="16" fill="#E8F2FF"/>
  <ellipse cx="314" cy="65"  rx="65" ry="28" fill="#D0E0F0"/>
  <ellipse cx="286" cy="75"  rx="40" ry="22" fill="#D8E8F5"/>
  <ellipse cx="342" cy="72"  rx="44" ry="20" fill="#D0E0F0"/>
  <ellipse cx="195" cy="50"  rx="50" ry="22" fill="#E0EEFF" opacity="0.8"/>
</g>
<!-- Snowy pine trees -->
<rect x="48"  y="175" width="10" height="145" rx="3" fill="#3C2010"/>
<path d="M53 190 L20 295 L86 295 Z"  fill="#2E6020"/>
<path d="M53 165 L16 282 L90 282 Z"  fill="#358025"/>
<path d="M53 142 L20 268 L86 268 Z"  fill="#3A8028"/>
<path d="M53 122 L24 252 L82 252 Z"  fill="#2E6020"/>
<!-- snow on pine -->
<path d="M20 295 C40 290 66 292 86 295" stroke="white" stroke-width="5" stroke-linecap="round" fill="none" opacity="0.8"/>
<path d="M16 282 C35 277 70 279 90 282" stroke="white" stroke-width="4.5" stroke-linecap="round" fill="none" opacity="0.75"/>
<path d="M20 268 C36 264 70 265 86 268" stroke="white" stroke-width="4" stroke-linecap="round" fill="none" opacity="0.7"/>
<path d="M24 252 C38 249 68 250 82 252" stroke="white" stroke-width="3.5" stroke-linecap="round" fill="none" opacity="0.65"/>

<rect x="334" y="180" width="9" height="140" rx="3" fill="#3C2010"/>
<path d="M338 195 L308 295 L368 295 Z" fill="#2E6020"/>
<path d="M338 170 L305 282 L371 282 Z" fill="#358025"/>
<path d="M338 148 L308 268 L368 268 Z" fill="#3A8028"/>
<path d="M338 128 L311 252 L365 252 Z" fill="#2E6020"/>
<path d="M308 295 C325 290 352 292 368 295" stroke="white" stroke-width="5" stroke-linecap="round" fill="none" opacity="0.8"/>
<path d="M305 282 C322 277 354 279 371 282" stroke="white" stroke-width="4.5" stroke-linecap="round" fill="none" opacity="0.75"/>
<path d="M308 268 C323 264 354 265 368 268" stroke="white" stroke-width="4" stroke-linecap="round" fill="none" opacity="0.7"/>
<!-- Snow ground -->
<path d="M0 262 C80 248 180 244 240 256 C305 244 370 252 390 262 L390 320 L0 320 Z" fill="white"/>
<rect x="0" y="270" width="390" height="50" fill="#EEF4FF"/>
<!-- Snow sparkle dots -->
<g fill="white" opacity="0.9">
  <circle cx="120" cy="258" r="3"/>
  <circle cx="168" cy="265" r="2.5"/>
  <circle cx="230" cy="260" r="3"/>
  <circle cx="278" cy="268" r="2.5"/>
</g>
<!-- Snowflakes falling -->
<g fill="white" opacity="0.65">
  <circle cx="88"  cy="140" r="3"/>
  <circle cx="144" cy="108" r="2.5"/>
  <circle cx="192" cy="130" r="3"/>
  <circle cx="248" cy="115" r="2.5"/>
  <circle cx="300" cy="138" r="3"/>
  <circle cx="355" cy="120" r="2.5"/>
  <circle cx="112" cy="170" r="2"/>
  <circle cx="168" cy="155" r="2"/>
  <circle cx="224" cy="162" r="2"/>
  <circle cx="332" cy="160" r="2"/>
</g>
<!-- Platform — snow mound -->
<ellipse cx="195" cy="300" rx="72" ry="16" fill="#B8CCD8" opacity="0.5"/>
<ellipse cx="195" cy="292" rx="70" ry="22" fill="url(#snPlatform)"/>
<ellipse cx="195" cy="285" rx="64" ry="14" fill="white" opacity="0.7"/>
<ellipse cx="183" cy="281" rx="22" ry="4"  fill="white" opacity="0.8"/>
</svg>''';

  static const String sakura = '''<svg viewBox="0 0 390 320" xmlns="http://www.w3.org/2000/svg">
<defs>
  <linearGradient id="skSky" x1="0" y1="0" x2="0" y2="1">
    <stop offset="0%"   stop-color="#FFE8F0"/>
    <stop offset="40%"  stop-color="#FFD0E5"/>
    <stop offset="75%"  stop-color="#FFBCD8"/>
    <stop offset="100%" stop-color="#FFAACE"/>
  </linearGradient>
  <radialGradient id="skPlatform" cx="50%" cy="30%" r="60%">
    <stop offset="0%"   stop-color="#FFF0F8"/>
    <stop offset="100%" stop-color="#F0A8C8"/>
  </radialGradient>
</defs>
<rect width="390" height="320" fill="url(#skSky)"/>
<!-- Sky clouds — pink tinted -->
<g opacity="0.82">
  <ellipse cx="72"  cy="60" rx="52" ry="23" fill="white"/>
  <ellipse cx="48"  cy="68" rx="32" ry="18" fill="white"/>
  <ellipse cx="96"  cy="66" rx="36" ry="17" fill="white"/>
  <ellipse cx="310" cy="50" rx="56" ry="24" fill="white"/>
  <ellipse cx="283" cy="58" rx="35" ry="19" fill="white"/>
  <ellipse cx="337" cy="56" rx="38" ry="18" fill="white"/>
</g>
<!-- Full sakura trees — both sides -->
<rect x="38" y="135" width="14" height="185" rx="5" fill="#6B3020"/>
<rect x="44" y="125" width="8"  height="35"  rx="3" fill="#6B3020"/>
<line x1="45" y1="175" x2="16"  y2="140" stroke="#6B3020" stroke-width="7"  stroke-linecap="round"/>
<line x1="47" y1="165" x2="78"  y2="130" stroke="#6B3020" stroke-width="6"  stroke-linecap="round"/>
<line x1="45" y1="190" x2="12"  y2="170" stroke="#6B3020" stroke-width="5"  stroke-linecap="round"/>
<!-- blossom clouds -->
<circle cx="45"  cy="128" r="42" fill="#FFB3C8" opacity="0.9"/>
<circle cx="18"  cy="135" r="30" fill="#FF94BE" opacity="0.85"/>
<circle cx="76"  cy="126" r="33" fill="#FFB3C8" opacity="0.87"/>
<circle cx="30"  cy="108" r="24" fill="#FF80AB" opacity="0.8"/>
<circle cx="62"  cy="105" r="26" fill="#FFB3C8" opacity="0.82"/>
<circle cx="45"  cy="96"  r="20" fill="#FF94BE" opacity="0.75"/>
<circle cx="8"   cy="118" r="18" fill="#FF80AB" opacity="0.7"/>
<!-- inner white -->
<circle cx="45"  cy="128" r="30" fill="white" opacity="0.2"/>
<circle cx="18"  cy="135" r="22" fill="white" opacity="0.2"/>

<rect x="340" y="140" width="12" height="180" rx="5" fill="#6B3020"/>
<rect x="344" y="130" width="8"  height="30"  rx="3" fill="#6B3020"/>
<line x1="345" y1="178" x2="374" y2="143" stroke="#6B3020" stroke-width="7" stroke-linecap="round"/>
<line x1="343" y1="168" x2="312" y2="132" stroke="#6B3020" stroke-width="6" stroke-linecap="round"/>
<circle cx="346" cy="133" r="40" fill="#FFB3C8" opacity="0.88"/>
<circle cx="372" cy="140" r="28" fill="#FF94BE" opacity="0.83"/>
<circle cx="316" cy="130" r="30" fill="#FFB3C8" opacity="0.85"/>
<circle cx="360" cy="112" r="22" fill="#FF80AB" opacity="0.78"/>
<circle cx="326" cy="108" r="24" fill="#FFB3C8" opacity="0.8"/>
<circle cx="346" cy="98"  r="18" fill="#FF94BE" opacity="0.73"/>
<circle cx="375" cy="120" r="16" fill="#FF80AB" opacity="0.68"/>
<circle cx="346" cy="133" r="28" fill="white"   opacity="0.2"/>
<!-- Ground -->
<path d="M0 265 C80 248 180 244 245 258 C315 244 370 252 390 265 L390 320 L0 320 Z" fill="#90C870"/>
<rect x="0" y="272" width="390" height="48" fill="#80B860"/>
<!-- Carpet of fallen petals -->
<g fill="#FFB3C8" opacity="0.7">
  <ellipse cx="108" cy="278" rx="7" ry="4" transform="rotate(-15 108 278)"/>
  <ellipse cx="142" cy="285" rx="6" ry="3.5" transform="rotate(20 142 285)"/>
  <ellipse cx="182" cy="275" rx="7" ry="4" transform="rotate(-30 182 275)"/>
  <ellipse cx="218" cy="282" rx="6" ry="3.5" transform="rotate(10 218 282)"/>
  <ellipse cx="258" cy="278" rx="7" ry="4" transform="rotate(25 258 278)"/>
  <ellipse cx="298" cy="284" rx="5.5" ry="3" transform="rotate(-20 298 284)"/>
  <ellipse cx="128" cy="293" rx="5" ry="3" transform="rotate(35 128 293)"/>
  <ellipse cx="275" cy="291" rx="5" ry="3" transform="rotate(-12 275 291)"/>
</g>
<!-- Heavy petal fall -->
<g fill="#FFB3C8" opacity="0.75">
  <ellipse cx="130" cy="142" rx="5" ry="3" transform="rotate(-18 130 142)"/>
  <ellipse cx="86"  cy="185" rx="4" ry="2.5" transform="rotate(12 86 185)"/>
  <ellipse cx="168" cy="110" rx="5" ry="3" transform="rotate(-30 168 110)"/>
  <ellipse cx="210" cy="145" rx="4" ry="2.5" transform="rotate(22 210 145)"/>
  <ellipse cx="248" cy="120" rx="5" ry="3" transform="rotate(-15 248 120)"/>
  <ellipse cx="284" cy="158" rx="4" ry="2.5" transform="rotate(35 284 158)"/>
  <ellipse cx="322" cy="130" rx="5" ry="3" transform="rotate(-25 322 130)"/>
  <ellipse cx="355" cy="168" rx="4" ry="2.5" transform="rotate(18 355 168)"/>
  <ellipse cx="195" cy="175" rx="5" ry="3" transform="rotate(-8 195 175)"/>
  <ellipse cx="148" cy="200" rx="4" ry="2.5" transform="rotate(28 148 200)"/>
  <ellipse cx="240" cy="190" rx="4" ry="2.5" transform="rotate(-20 240 190)"/>
</g>
<!-- Platform -->
<ellipse cx="195" cy="300" rx="72" ry="15" fill="#6A9850" opacity="0.5"/>
<ellipse cx="195" cy="292" rx="70" ry="22" fill="url(#skPlatform)"/>
<ellipse cx="195" cy="287" rx="62" ry="14" fill="#FFE0F0" opacity="0.5"/>
<ellipse cx="183" cy="283" rx="20" ry="4"  fill="white" opacity="0.3"/>
<!-- petals on platform -->
<ellipse cx="152" cy="290" rx="5" ry="3" fill="#FFB3C8" opacity="0.65" transform="rotate(-18 152 290)"/>
<ellipse cx="240" cy="288" rx="4.5" ry="2.8" fill="#FF94BE" opacity="0.6" transform="rotate(22 240 288)"/>
</svg>''';

  static const String rainbow = '''<svg viewBox="0 0 390 320" xmlns="http://www.w3.org/2000/svg">
<defs>
  <linearGradient id="rbSky" x1="0" y1="0" x2="0" y2="1">
    <stop offset="0%"   stop-color="#B0E0FF"/>
    <stop offset="60%"  stop-color="#D8F0FF"/>
    <stop offset="100%" stop-color="#F0FAFF"/>
  </linearGradient>
  <radialGradient id="rbPlatform" cx="50%" cy="30%" r="60%">
    <stop offset="0%"   stop-color="#FFFEF0"/>
    <stop offset="100%" stop-color="#C8E0B0"/>
  </radialGradient>
</defs>
<rect width="390" height="320" fill="url(#rbSky)"/>
<!-- Rainbow arcs -->
<path d="M-30 260 C-30 80 420 80 420 260" stroke="#FF6B6B" stroke-width="10" fill="none" opacity="0.55"/>
<path d="M-20 260 C-20 94 410 94 410 260"  stroke="#FF9F40" stroke-width="10" fill="none" opacity="0.5"/>
<path d="M-10 260 C-10 108 400 108 400 260" stroke="#FFD700" stroke-width="10" fill="none" opacity="0.5"/>
<path d="M0 260 C0 122 390 122 390 260"    stroke="#69DB7C" stroke-width="10" fill="none" opacity="0.5"/>
<path d="M10 260 C10 136 380 136 380 260"  stroke="#74C0FC" stroke-width="10" fill="none" opacity="0.5"/>
<path d="M20 260 C20 150 370 150 370 260"  stroke="#9775FA" stroke-width="10" fill="none" opacity="0.5"/>
<!-- Big happy clouds -->
<g opacity="0.95">
  <ellipse cx="80"  cy="88"  rx="58" ry="28" fill="white"/>
  <ellipse cx="52"  cy="98"  rx="36" ry="22" fill="white"/>
  <ellipse cx="108" cy="95"  rx="40" ry="21" fill="white"/>
  <ellipse cx="80"  cy="104" rx="60" ry="16" fill="white"/>
  <ellipse cx="66"  cy="76"  rx="30" ry="24" fill="white"/>
  <ellipse cx="96"  cy="73"  rx="26" ry="21" fill="white"/>

  <ellipse cx="316" cy="74"  rx="55" ry="26" fill="white"/>
  <ellipse cx="290" cy="83"  rx="34" ry="20" fill="white"/>
  <ellipse cx="342" cy="81"  rx="37" ry="19" fill="white"/>
  <ellipse cx="316" cy="89"  rx="57" ry="15" fill="white"/>
  <ellipse cx="303" cy="62"  rx="26" ry="22" fill="white"/>
  <ellipse cx="330" cy="60"  rx="24" ry="20" fill="white"/>
</g>
<!-- Green rolling hills -->
<path d="M0 255 C60 228 140 220 210 234 C275 220 345 228 390 255 L390 320 L0 320 Z" fill="#78C840"/>
<rect x="0" y="262" width="390" height="58" fill="#68B830"/>
<!-- Rainbow flowers -->
<g>
  <circle cx="115" cy="258" r="6" fill="#FF6B6B"/><circle cx="115" cy="258" r="3" fill="white"/>
  <circle cx="145" cy="265" r="5" fill="#FF9F40"/><circle cx="145" cy="265" r="2.5" fill="white"/>
  <circle cx="175" cy="260" r="6" fill="#FFD700"/><circle cx="175" cy="260" r="3" fill="white"/>
  <circle cx="220" cy="265" r="5" fill="#69DB7C"/><circle cx="220" cy="265" r="2.5" fill="white"/>
  <circle cx="250" cy="258" r="6" fill="#74C0FC"/><circle cx="250" cy="258" r="3" fill="white"/>
  <circle cx="280" cy="264" r="5" fill="#9775FA"/><circle cx="280" cy="264" r="2.5" fill="white"/>
</g>
<!-- Gold pot at end of rainbow -->
<ellipse cx="380" cy="255" rx="18" ry="14" fill="#8B6914" opacity="0.85"/>
<ellipse cx="380" cy="248" rx="16" ry="10" fill="#FFD700" opacity="0.9"/>
<ellipse cx="380" cy="246" rx="11" ry="6" fill="#FFEE88" opacity="0.8"/>
<path d="M372 255 C368 248 366 240 372 236 C378 240 388 246 388 255" stroke="#8B6914" stroke-width="3" fill="none"/>
<!-- Platform -->
<ellipse cx="195" cy="300" rx="72" ry="15" fill="#50A030" opacity="0.5"/>
<ellipse cx="195" cy="292" rx="70" ry="22" fill="url(#rbPlatform)"/>
<ellipse cx="195" cy="287" rx="62" ry="14" fill="white" opacity="0.4"/>
<ellipse cx="183" cy="283" rx="18" ry="4"  fill="white" opacity="0.35"/>
</svg>''';

  static const String temple = '''<svg viewBox="0 0 390 320" xmlns="http://www.w3.org/2000/svg">
<defs>
  <linearGradient id="tpSky" x1="0" y1="0" x2="0" y2="1">
    <stop offset="0%"   stop-color="#1A1A2E"/>
    <stop offset="35%"  stop-color="#2D1B4E"/>
    <stop offset="65%"  stop-color="#4A2060"/>
    <stop offset="100%" stop-color="#6B3070"/>
  </linearGradient>
  <radialGradient id="tpMoon" cx="50%" cy="50%" r="50%">
    <stop offset="0%"   stop-color="#FFFDE0"/>
    <stop offset="100%" stop-color="#FFE880" stop-opacity="0"/>
  </radialGradient>
  <radialGradient id="tpPlatform" cx="50%" cy="30%" r="60%">
    <stop offset="0%"   stop-color="#F8E8D0"/>
    <stop offset="100%" stop-color="#A07840"/>
  </radialGradient>
</defs>
<rect width="390" height="320" fill="url(#tpSky)"/>
<!-- Stars -->
<g fill="white" opacity="0.7">
  <circle cx="28" cy="18" r="1.5"/><circle cx="72" cy="10" r="1.2"/>
  <circle cx="115" cy="22" r="1.8"/><circle cx="158" cy="8" r="1.2"/>
  <circle cx="200" cy="18" r="1.5"/><circle cx="244" cy="6" r="2"/>
  <circle cx="290" cy="16" r="1.2"/><circle cx="334" cy="10" r="1.8"/>
  <circle cx="372" cy="22" r="1.2"/>
</g>
<!-- Moon -->
<circle cx="320" cy="62" r="44" fill="url(#tpMoon)" opacity="0.9"/>
<circle cx="320" cy="62" r="32" fill="#FFFDE0" opacity="0.95"/>
<circle cx="313" cy="55" r="8"  fill="#F5EBD0" opacity="0.4"/>
<circle cx="326" cy="68" r="6"  fill="#F5EBD0" opacity="0.35"/>
<!-- Japanese temple silhouette -->
<!-- Main structure -->
<rect x="118" y="195" width="154" height="85" rx="2" fill="#1A0A20"/>
<!-- First roof tier -->
<path d="M95 195 L195 155 L295 195 Z" fill="#2A1030"/>
<path d="M95 195 L295 195 L285 200 L105 200 Z" fill="#180820"/>
<!-- Second roof tier -->
<path d="M120 158 L195 128 L270 158 Z" fill="#2A1030"/>
<path d="M120 158 L270 158 L262 163 L128 163 Z" fill="#180820"/>
<!-- Top tier -->
<path d="M145 130 L195 108 L245 130 Z" fill="#2A1030"/>
<path d="M145 130 L245 130 L238 135 L152 135 Z" fill="#180820"/>
<!-- Finial -->
<rect x="192" y="90" width="6" height="20" rx="2" fill="#FFD700"/>
<circle cx="195" cy="88" r="5" fill="#FFD700"/>
-- Temple windows (glowing) -->
<rect x="148" y="218" width="22" height="28" rx="3" fill="#FFB040" opacity="0.8"/>
<rect x="148" y="218" width="22" height="28" rx="3" fill="#FFEE80" opacity="0.35"/>
<rect x="220" y="218" width="22" height="28" rx="3" fill="#FFB040" opacity="0.8"/>
<rect x="220" y="218" width="22" height="28" rx="3" fill="#FFEE80" opacity="0.35"/>
<!-- Gate (torii) -->
<rect x="70"  y="210" width="8"  height="70" rx="2" fill="#8B1A10"/>
<rect x="170" y="210" width="8"  height="70" rx="2" fill="#8B1A10" transform="translate(140,0)"/>
<rect x="68"  y="218" width="116" height="8"  rx="2" fill="#C02018"/>
<rect x="62"  y="210" width="128" height="6"  rx="2" fill="#A01810"/>
<!-- Lanterns hanging from gate -->
<ellipse cx="85"  cy="240" rx="7" ry="10" fill="#FF6020" opacity="0.9"/>
<ellipse cx="85"  cy="240" rx="5" ry="7"  fill="#FFB040" opacity="0.6"/>
<ellipse cx="305" cy="240" rx="7" ry="10" fill="#FF6020" opacity="0.9"/>
<ellipse cx="305" cy="240" rx="5" ry="7"  fill="#FFB040" opacity="0.6"/>
<!-- Hanging lines -->
<line x1="85"  y1="218" x2="85"  y2="232" stroke="#8B6040" stroke-width="1.5"/>
<line x1="305" y1="218" x2="305" y2="232" stroke="#8B6040" stroke-width="1.5"/>
<!-- Ground / stone path -->
<path d="M0 272 C80 258 165 252 225 264 C295 252 365 261 390 272 L390 320 L0 320 Z" fill="#302040"/>
<rect x="0" y="278" width="390" height="42" fill="#201830"/>
<!-- Stone path to temple -->
<g fill="#3A2850" opacity="0.8">
  <ellipse cx="195" cy="282" rx="18" ry="6"/>
  <ellipse cx="195" cy="294" rx="15" ry="5"/>
  <ellipse cx="195" cy="306" rx="14" ry="5"/>
</g>
<!-- Cherry blossoms at night (silhouette with glow) -->
<circle cx="42"  cy="182" r="28" fill="#2A1030" opacity="0.9"/>
<circle cx="28"  cy="190" r="20" fill="#330C3A" opacity="0.85"/>
<circle cx="56"  cy="178" r="22" fill="#2A1030" opacity="0.88"/>
<circle cx="42"  cy="168" r="16" fill="#3A1040" opacity="0.8"/>
<!-- petal glow hints -->
<circle cx="42"  cy="182" r="28" fill="#FF80AB" opacity="0.06"/>
<circle cx="348" cy="185" r="26" fill="#2A1030" opacity="0.9"/>
<circle cx="362" cy="192" r="18" fill="#330C3A" opacity="0.85"/>
<circle cx="336" cy="181" r="20" fill="#2A1030" opacity="0.88"/>
<circle cx="348" cy="171" r="14" fill="#3A1040" opacity="0.8"/>
<circle cx="348" cy="185" r="26" fill="#FF80AB" opacity="0.06"/>
<!-- Platform -->
<ellipse cx="195" cy="300" rx="72" ry="15" fill="#100818" opacity="0.6"/>
<ellipse cx="195" cy="292" rx="70" ry="22" fill="url(#tpPlatform)"/>
<ellipse cx="195" cy="287" rx="60" ry="14" fill="#F0D890" opacity="0.3"/>
<ellipse cx="183" cy="283" rx="18" ry="4"  fill="white" opacity="0.18"/>
<!-- Lantern glow on platform -->
<ellipse cx="195" cy="290" rx="55" ry="10" fill="#FF8030" opacity="0.07"/>
</svg>''';

  static const String enchanted = '''<svg viewBox="0 0 390 320" xmlns="http://www.w3.org/2000/svg">
<defs>
  <linearGradient id="enSky" x1="0" y1="0" x2="0" y2="1">
    <stop offset="0%"   stop-color="#0A2010"/>
    <stop offset="35%"  stop-color="#143020"/>
    <stop offset="65%"  stop-color="#1E4828"/>
    <stop offset="100%" stop-color="#286038"/>
  </linearGradient>
  <radialGradient id="enGlow1" cx="50%" cy="50%" r="50%">
    <stop offset="0%"   stop-color="#44FF88" stop-opacity="0.35"/>
    <stop offset="100%" stop-color="#44FF88" stop-opacity="0"/>
  </radialGradient>
  <radialGradient id="enGlow2" cx="50%" cy="50%" r="50%">
    <stop offset="0%"   stop-color="#88FFCC" stop-opacity="0.3"/>
    <stop offset="100%" stop-color="#88FFCC" stop-opacity="0"/>
  </radialGradient>
  <radialGradient id="enPlatform" cx="50%" cy="30%" r="60%">
    <stop offset="0%"   stop-color="#D0FFE8"/>
    <stop offset="100%" stop-color="#408850"/>
  </radialGradient>
</defs>
<rect width="390" height="320" fill="url(#enSky)"/>
<!-- Magical forest glow orbs -->
<circle cx="80"  cy="140" r="55" fill="url(#enGlow1)"/>
<circle cx="310" cy="120" r="50" fill="url(#enGlow2)"/>
<circle cx="195" cy="100" r="40" fill="url(#enGlow1)" opacity="0.6"/>
<!-- Stars -->
<g fill="#CCFFCC" opacity="0.7">
  <circle cx="44"  cy="18" r="2"/><circle cx="88"  cy="8"  r="1.5"/>
  <circle cx="135" cy="24" r="1.8"/><circle cx="185" cy="10" r="1.5"/>
  <circle cx="230" cy="22" r="2"/><circle cx="278" cy="12" r="1.8"/>
  <circle cx="326" cy="20" r="1.5"/><circle cx="372" cy="8"  r="2"/>
</g>
<!-- Crescent moon — green-lit -->
<circle cx="66"  cy="52" r="26" fill="#D0FFD8" opacity="0.85"/>
<circle cx="78"  cy="46" r="20" fill="#143020"/>
<circle cx="52"  cy="44" r="6"  fill="#B0EEC0" opacity="0.4"/>
<!-- Giant enchanted trees -->
<!-- Left mega tree -->
<rect x="34"  y="110" width="18" height="210" rx="6" fill="#1A3A18"/>
<ellipse cx="43"  cy="118" rx="60" ry="52" fill="#1E5028"/>
<ellipse cx="43"  cy="100" rx="52" ry="44" fill="#226030"/>
<ellipse cx="43"  cy="84"  rx="42" ry="36" fill="#2A7038"/>
<ellipse cx="43"  cy="70"  rx="32" ry="28" fill="#228830"/>
<ellipse cx="28"  cy="112" rx="34" ry="26" fill="#1E5028" opacity="0.85"/>
<ellipse cx="60"  cy="108" rx="30" ry="24" fill="#226030" opacity="0.85"/>
<!-- bioluminescent patches -->
<circle cx="28"  cy="100" r="8"  fill="#44FF88" opacity="0.22"/>
<circle cx="58"  cy="88"  r="6"  fill="#66FFAA" opacity="0.2"/>
<circle cx="40"  cy="72"  r="7"  fill="#44FF88" opacity="0.18"/>
<!-- Right tree -->
<rect x="342" y="118" width="16" height="202" rx="5" fill="#1A3A18"/>
<ellipse cx="350" cy="126" rx="56" ry="48" fill="#1E5028"/>
<ellipse cx="350" cy="109" rx="48" ry="41" fill="#226030"/>
<ellipse cx="350" cy="93"  rx="38" ry="33" fill="#2A7038"/>
<ellipse cx="350" cy="80"  rx="28" ry="26" fill="#228830"/>
<circle cx="360" cy="100" r="7"  fill="#44FF88" opacity="0.22"/>
<circle cx="336" cy="88"  r="6"  fill="#66FFAA" opacity="0.2"/>
<!-- Hanging vines -->
<g stroke="#2E6838" stroke-width="2" fill="none" opacity="0.7">
  <path d="M18 120 C14 145 20 165 16 185 C12 205 18 225 14 245"/>
  <path d="M68 105 C72 130 66 150 70 170 C74 190 68 210 72 228"/>
  <path d="M326 112 C322 138 328 158 324 178 C320 198 326 218 322 240"/>
  <path d="M372 108 C376 133 370 153 374 173 C378 193 372 213 376 232"/>
</g>
<!-- Glowing flowers on vines -->
<g>
  <circle cx="16"  cy="185" r="5"  fill="#44FF88" opacity="0.8"/>
  <circle cx="16"  cy="185" r="9"  fill="#44FF88" opacity="0.2"/>
  <circle cx="70"  cy="168" r="4.5" fill="#66FFAA" opacity="0.8"/>
  <circle cx="70"  cy="168" r="8"  fill="#66FFAA" opacity="0.2"/>
  <circle cx="322" cy="178" r="5"  fill="#44FF88" opacity="0.8"/>
  <circle cx="322" cy="178" r="9"  fill="#44FF88" opacity="0.2"/>
  <circle cx="374" cy="170" r="4.5" fill="#88FFCC" opacity="0.8"/>
  <circle cx="374" cy="170" r="8"  fill="#88FFCC" opacity="0.2"/>
</g>
<!-- Forest floor -->
<path d="M0 265 C70 248 165 242 228 255 C298 242 368 252 390 265 L390 320 L0 320 Z" fill="#143020"/>
<rect x="0" y="272" width="390" height="48" fill="#0A1C10"/>
<!-- Bioluminescent mushrooms -->
<g>
  <ellipse cx="115" cy="278" rx="10" ry="4"  fill="#22AA44" opacity="0.7"/>
  <ellipse cx="115" cy="272" rx="9"  ry="12" fill="#44CC66"/>
  <ellipse cx="115" cy="268" rx="6"  ry="4"  fill="#88FFAA" opacity="0.8"/>
  <circle  cx="115" cy="272" r="12"          fill="#44CC66" opacity="0.15"/>

  <ellipse cx="282" cy="274" rx="9"  ry="3.5" fill="#22AA44" opacity="0.7"/>
  <ellipse cx="282" cy="268" rx="8"  ry="11"  fill="#33BB55"/>
  <ellipse cx="282" cy="264" rx="5.5" rx="5.5" ry="3.5" fill="#77FFAA" opacity="0.8"/>
  <circle  cx="282" cy="268" r="11"           fill="#33BB55" opacity="0.15"/>

  <ellipse cx="155" cy="284" rx="6"  ry="2.5" fill="#1A8833" opacity="0.6"/>
  <ellipse cx="155" cy="279" rx="5"  ry="8"   fill="#2A9944"/>
  <circle  cx="155" cy="279" r="7"             fill="#2A9944" opacity="0.14"/>

  <ellipse cx="238" cy="282" rx="7"  ry="3"   fill="#22AA44" opacity="0.65"/>
  <ellipse cx="238" cy="276" rx="6"  ry="9"   fill="#33BB55"/>
  <circle  cx="238" cy="276" r="8"             fill="#33BB55" opacity="0.14"/>
</g>
<!-- Fireflies -->
<g>
  <circle cx="108" cy="246" r="4"   fill="#CCFF66" opacity="0.85"/>
  <circle cx="108" cy="246" r="8"   fill="#AAEE44" opacity="0.22"/>
  <circle cx="165" cy="258" r="3.5" fill="#AAFFCC" opacity="0.8"/>
  <circle cx="165" cy="258" r="7"   fill="#88EEA0" opacity="0.2"/>
  <circle cx="248" cy="250" r="4"   fill="#CCFF66" opacity="0.85"/>
  <circle cx="248" cy="250" r="8"   fill="#AAEE44" opacity="0.22"/>
  <circle cx="302" cy="244" r="3"   fill="#AAFFCC" opacity="0.75"/>
  <circle cx="302" cy="244" r="6"   fill="#88EEA0" opacity="0.2"/>
</g>
<!-- Platform — ancient mossy stone with glowing runes -->
<ellipse cx="195" cy="300" rx="72" ry="16" fill="#050E08" opacity="0.7"/>
<ellipse cx="195" cy="292" rx="70" ry="22" fill="url(#enPlatform)"/>
<ellipse cx="195" cy="287" rx="62" ry="14" fill="#A0FFCC" opacity="0.25"/>
<ellipse cx="183" cy="283" rx="20" ry="4"  fill="white" opacity="0.15"/>
<!-- rune glows -->
<circle cx="152" cy="290" r="4" fill="#44FF88" opacity="0.5"/>
<circle cx="195" cy="292" r="5" fill="#66FFAA" opacity="0.45"/>
<circle cx="238" cy="290" r="4" fill="#44FF88" opacity="0.5"/>
<!-- forest glow on platform -->
<ellipse cx="195" cy="290" rx="55" ry="10" fill="#44FF88" opacity="0.06"/>
</svg>''';
}
