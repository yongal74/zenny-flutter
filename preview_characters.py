import re

# Stage parameters: [headRx, headRy, eyeScale, bodyRx, bodyRy]
STAGES = {
    1: (78.0, 76.0, 1.18, 52.0, 37.0),
    3: (74.0, 72.0, 1.06, 57.0, 39.0),
    5: (70.0, 68.0, 1.00, 61.0, 41.0),
    7: (66.0, 64.0, 1.00, 65.0, 43.0),
}

def f(v): return f"{v:.1f}"

def eye_svg(cx, cy, iris_id, dark, scale=1.0):
    rw = 22.0 * scale; rh = 20.0 * scale; ri = 16.0 * scale; rp = 9.0 * scale
    return (
        f'<ellipse cx="{f(cx)}" cy="{f(cy)}" rx="{f(rw)}" ry="{f(rh)}" fill="white"/>'
        f'<ellipse cx="{f(cx)}" cy="{f(cy+1.5)}" rx="{f(ri)}" ry="{f(ri+1)}" fill="url(#{iris_id})"/>'
        f'<ellipse cx="{f(cx)}" cy="{f(cy+2.5)}" rx="{f(rp)}" ry="{f(rp+0.5)}" fill="{dark}"/>'
        f'<ellipse cx="{f(cx-rp*0.5)}" cy="{f(cy-rp*0.52)}" rx="{f(rp*0.54)}" ry="{f(rp*0.62)}" fill="white" opacity="0.96"/>'
        f'<circle cx="{f(cx+rp*0.5)}" cy="{f(cy+rp*0.08)}" r="{f(rp*0.3)}" fill="white" opacity="0.88"/>'
        f'<path d="M{f(cx-rw)} {f(cy-1)} C{f(cx-rw*0.5)} {f(cy-rh*0.9)} {f(cx+rw*0.5)} {f(cy-rh*0.9)} {f(cx+rw)} {f(cy-1)}" stroke="{dark}" stroke-width="3" stroke-linecap="round" fill="none"/>'
    )

def evo_overlay(stage, glow, mark):
    if stage < 6: return ''
    max_s = stage == 7
    w = 2.5 if max_s else 1.8
    op = 0.6 if max_s else 0.35
    rays = ''
    if max_s:
        rays = (
            f'<line x1="120" y1="16" x2="120" y2="-12" stroke="{glow}" stroke-width="3" opacity="0.28"/>'
            f'<line x1="152" y1="24" x2="170" y2="4" stroke="{glow}" stroke-width="2.5" opacity="0.28"/>'
            f'<line x1="88" y1="24" x2="70" y2="4" stroke="{glow}" stroke-width="2.5" opacity="0.28"/>'
            f'<circle cx="87" cy="255" r="24" fill="{glow}" opacity="0.2"/>'
            f'<circle cx="153" cy="255" r="24" fill="{glow}" opacity="0.2"/>'
        )
    return (
        f'<ellipse cx="120" cy="150" rx="114" ry="126" fill="none" stroke="{glow}" stroke-width="{w}" opacity="{op}"/>'
        f'<ellipse cx="87" cy="98" rx="26" ry="25" fill="none" stroke="{glow}" stroke-width="2.2" opacity="0.55"/>'
        f'<ellipse cx="153" cy="98" rx="26" ry="25" fill="none" stroke="{glow}" stroke-width="2.2" opacity="0.55"/>'
        f'<ellipse cx="120" cy="64" rx="10" ry="9" fill="{mark}" opacity="0.92"/>'
        f'<ellipse cx="120" cy="64" rx="5.5" ry="5" fill="white" opacity="0.78"/>'
        f'<circle cx="119" cy="63" r="2.2" fill="white" opacity="0.96"/>'
        + rays
    )

def hana_acc(stage):
    if stage in (1, 2):
        return ('<path d="M108 40 C102 32 96 34 98 40 C100 46 107 46 108 40 Z" fill="#FF5599"/>'
                '<path d="M132 40 C138 32 144 34 142 40 C140 46 133 46 132 40 Z" fill="#FF5599"/>'
                '<ellipse cx="120" cy="40" rx="8" ry="5" fill="#FF2277"/>'
                '<ellipse cx="119" cy="38" rx="1.8" ry="1.3" fill="white" opacity="0.9"/>')
    if stage in (3, 4):
        return ('<g transform="translate(120,34)">'
                '<ellipse cx="0" cy="-11" rx="7" ry="4.5" fill="#FFB7C5" transform="rotate(0)"/>'
                '<ellipse cx="0" cy="-11" rx="7" ry="4.5" fill="#FF85A1" transform="rotate(72)"/>'
                '<ellipse cx="0" cy="-11" rx="7" ry="4.5" fill="#FFB7C5" transform="rotate(144)"/>'
                '<ellipse cx="0" cy="-11" rx="7" ry="4.5" fill="#FF85A1" transform="rotate(216)"/>'
                '<circle cx="0" cy="0" r="6" fill="#FF2277"/>'
                '<circle cx="0" cy="0" r="3" fill="#FFE0EE"/>'
                '</g>')
    if stage in (5, 6):
        return ('<path d="M88 44 C96 32 108 26 120 26 C132 26 144 32 152 44 C146 48 132 52 120 52 C108 52 94 48 88 44 Z" fill="#CC44FF"/>'
                '<ellipse cx="120" cy="28" rx="7" ry="6" fill="#FF94BE"/>')
    return ('<ellipse cx="120" cy="10" rx="52" ry="7" fill="#CC44FF" opacity="0.4"/>'
            '<ellipse cx="120" cy="10" rx="52" ry="7" fill="none" stroke="#FF94BE" stroke-width="2.5" opacity="0.95"/>'
            '<path d="M86 44 C90 30 104 22 120 22 C136 22 150 30 154 44 C148 50 134 55 120 55 C106 55 92 50 86 44 Z" fill="#CC44FF"/>'
            '<ellipse cx="120" cy="24" rx="8" ry="7" fill="#FFD700"/>')

def build_hana(stage):
    hRx, hRy, eyeSc, bRx, bRy = STAGES[stage]
    evo = evo_overlay(stage, '#FF6BAE', '#E040FB')
    acc = hana_acc(stage)
    eyes = eye_svg(87, 98, 'hIris', '#3D0055', scale=eyeSc) + eye_svg(153, 98, 'hIris', '#3D0055', scale=eyeSc)
    return (
        '<svg viewBox="0 0 240 280" xmlns="http://www.w3.org/2000/svg">'
        '<defs>'
        '<radialGradient id="hFur" cx="40%" cy="28%" r="68%">'
        '<stop offset="0%" stop-color="#FFF5F8"/><stop offset="38%" stop-color="#FFE0EE"/>'
        '<stop offset="72%" stop-color="#FFC8DE"/><stop offset="100%" stop-color="#FF94BE"/>'
        '</radialGradient>'
        '<radialGradient id="hBody" cx="38%" cy="25%" r="72%">'
        '<stop offset="0%" stop-color="#FFF0F6"/><stop offset="55%" stop-color="#FFCCE0"/>'
        '<stop offset="100%" stop-color="#FF9CC8"/>'
        '</radialGradient>'
        '<linearGradient id="hEar" x1="20%" y1="0%" x2="80%" y2="100%">'
        '<stop offset="0%" stop-color="#FFD6EA"/><stop offset="50%" stop-color="#FFB0D0"/>'
        '<stop offset="100%" stop-color="#FF7AB0"/>'
        '</linearGradient>'
        '<linearGradient id="hEarIn" x1="0%" y1="0%" x2="100%" y2="100%">'
        '<stop offset="0%" stop-color="#FFE8F2"/><stop offset="100%" stop-color="#FFAAD2"/>'
        '</linearGradient>'
        '<radialGradient id="hIris" cx="32%" cy="22%" r="72%">'
        '<stop offset="0%" stop-color="#F5AAFF"/><stop offset="30%" stop-color="#CC44FF"/>'
        '<stop offset="65%" stop-color="#9400D3"/><stop offset="100%" stop-color="#4A0080"/>'
        '</radialGradient>'
        '<radialGradient id="hGlow" cx="50%" cy="45%" r="55%">'
        '<stop offset="0%" stop-color="#FF94BE" stop-opacity="0.32"/>'
        '<stop offset="100%" stop-color="#FF94BE" stop-opacity="0"/>'
        '</radialGradient>'
        '<radialGradient id="hNose" cx="35%" cy="30%" r="65%">'
        '<stop offset="0%" stop-color="#FF6699"/><stop offset="100%" stop-color="#CC1155"/>'
        '</radialGradient>'
        '</defs>'
        '<ellipse cx="120" cy="152" rx="112" ry="118" fill="url(#hGlow)"/>'
        '<ellipse cx="120" cy="268" rx="54" ry="6" fill="#CC7799" opacity="0.18"/>'
        '<path d="M162 226 C180 216 196 204 190 192 C184 180 168 184 163 198 C158 210 160 222 162 226 Z" fill="url(#hFur)"/>'
        f'<ellipse cx="120" cy="222" rx="{int(bRx)}" ry="{int(bRy)}" fill="url(#hBody)"/>'
        '<ellipse cx="120" cy="230" rx="32" ry="22" fill="white" opacity="0.42"/>'
        '<path d="M58 82 C42 72 28 78 26 96 C22 118 30 150 40 166 C48 180 62 182 70 170 C78 156 78 126 76 102 C74 86 66 78 58 82 Z" fill="url(#hEar)"/>'
        '<path d="M62 90 C50 82 38 88 36 104 C32 124 38 152 46 166 C52 176 62 176 66 166 C70 152 70 122 68 102 C66 88 66 88 62 90 Z" fill="url(#hEarIn)" opacity="0.7"/>'
        '<path d="M182 82 C198 72 212 78 214 96 C218 118 210 150 200 166 C192 180 178 182 170 170 C162 156 162 126 164 102 C166 86 174 78 182 82 Z" fill="url(#hEar)"/>'
        '<path d="M178 90 C190 82 202 88 204 104 C208 124 202 152 194 166 C188 176 178 176 174 166 C170 152 170 122 172 102 C174 88 174 88 178 90 Z" fill="url(#hEarIn)" opacity="0.7"/>'
        f'<ellipse cx="121" cy="103" rx="{int(hRx+1.5)}" ry="{int(hRy+1.5)}" fill="#FF94BE" opacity="0.14"/>'
        f'<ellipse cx="120" cy="102" rx="{int(hRx)}" ry="{int(hRy)}" fill="url(#hFur)"/>'
        '<ellipse cx="92" cy="75" rx="26" ry="18" fill="white" opacity="0.22"/>'
        '<path d="M102 38 C108 26 116 22 120 26 C124 22 132 26 138 38" stroke="#FFCDE0" stroke-width="7" stroke-linecap="round" fill="none"/>'
        '<ellipse cx="70" cy="116" rx="24" ry="15" fill="#FF8BB8" opacity="0.38"/>'
        '<ellipse cx="170" cy="116" rx="24" ry="15" fill="#FF8BB8" opacity="0.38"/>'
        + eyes + evo +
        '<path d="M68 78 C76 69 98 68 110 74" stroke="#CC5588" stroke-width="3" stroke-linecap="round" fill="none"/>'
        '<path d="M130 74 C142 68 164 69 172 78" stroke="#CC5588" stroke-width="3" stroke-linecap="round" fill="none"/>'
        '<path d="M113 129 C113 125 120 122 120 127 C120 122 127 125 127 129 C127 134 120 139 120 139 C120 139 113 134 113 129 Z" fill="url(#hNose)"/>'
        '<ellipse cx="116" cy="126" rx="3" ry="2" fill="white" opacity="0.72"/>'
        '<path d="M111 143 C115 150 119 148 120 143 C121 148 125 150 129 143" stroke="#CC2266" stroke-width="2.2" stroke-linecap="round" fill="none"/>'
        '<rect x="93" y="164" width="54" height="14" rx="7" fill="#CC44FF"/>'
        '<rect x="93" y="165" width="54" height="5" rx="2.5" fill="#E888FF" opacity="0.55"/>'
        '<ellipse cx="120" cy="171" rx="9" ry="8" fill="#FF94BE"/>'
        '<ellipse cx="88" cy="254" rx="23" ry="16" fill="url(#hFur)"/>'
        '<ellipse cx="152" cy="254" rx="23" ry="16" fill="url(#hFur)"/>'
        '<ellipse cx="79" cy="258" rx="6" ry="4.5" fill="#FFB8D4"/>'
        '<ellipse cx="88" cy="261" rx="6" ry="4.5" fill="#FFB8D4"/>'
        '<ellipse cx="97" cy="258" rx="6" ry="4.5" fill="#FFB8D4"/>'
        + acc +
        '<path d="M34 62 L35.5 55 L37 62 L44 63.5 L37 65 L35.5 72 L34 65 L27 63.5 Z" fill="#FF94BE" opacity="0.85"/>'
        '</svg>'
    )

html_parts = [
    '<!DOCTYPE html><html><head><meta charset="utf-8">',
    '<title>Zenny Character Preview</title>',
    '<style>',
    'body{background:#0D0B1A;color:white;font-family:system-ui;padding:20px;}',
    'h1{color:#CC44FF;text-align:center;margin-bottom:4px;}',
    '.subtitle{text-align:center;color:#888;margin-bottom:32px;}',
    '.char-section{margin:24px 0;}',
    'h2{color:#FF94BE;margin-bottom:12px;}',
    '.char-row{display:flex;gap:16px;flex-wrap:wrap;}',
    '.char-card{background:#1A1530;border:1px solid #2D2650;border-radius:16px;padding:16px;text-align:center;}',
    '.char-card svg{width:140px;height:163px;}',
    '.char-card p{margin:8px 0 0;color:#aaa;font-size:12px;}',
    '.lv-badge{display:inline-block;background:linear-gradient(to right,#7B4FFF,#5A3FC0);'
    'color:white;font-size:11px;font-weight:700;padding:2px 10px;border-radius:10px;margin-top:4px;}',
    '</style></head><body>',
    '<h1>🐾 Zenny Characters</h1>',
    '<p class="subtitle">Hana — 핑크 말티즈 | Stages 1, 3, 5, 7</p>',
]

html_parts.append('<div class="char-section"><h2>🌸 Hana (핑크 말티즈)</h2><div class="char-row">')
for stage in [1, 3, 5, 7]:
    svg = build_hana(stage)
    label = '✨ Evolved' if stage >= 6 else f'Growth {stage}'
    html_parts.append(
        f'<div class="char-card">{svg}'
        f'<p>{label}</p>'
        f'<span class="lv-badge">Lv {stage}</span>'
        f'</div>'
    )
html_parts.append('</div></div>')
html_parts.append('</body></html>')

with open('character_preview.html', 'w', encoding='utf-8') as f:
    f.write(''.join(html_parts))

print('Done: character_preview.html')
