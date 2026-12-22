"""Generate adaptive-style launcher icons for ChadRoutine (teal #0F6E6E rounded square + crisp pulse mark)."""
import os
from PIL import Image, ImageDraw

TEAL = (15, 110, 110, 255)   # #0F6E6E
WHITE = (255, 255, 255, 255)
SIZES = {
    "mipmap-mdpi": 48,
    "mipmap-hdpi": 72,
    "mipmap-xhdpi": 96,
    "mipmap-xxhdpi": 144,
    "mipmap-xxxhdpi": 192,
}

base = os.path.join("android", "app", "src", "main", "res")

def make_icon(px: int) -> Image.Image:
    # Draw at 4x for smooth anti-aliasing
    s = px * 4
    img = Image.new("RGBA", (s, s), (0, 0, 0, 0))
    d = ImageDraw.Draw(img)
    pad = int(s * 0.06)
    rad = int(s * 0.22)
    d.rounded_rectangle([pad, pad, s - pad, s - pad], radius=rad, fill=TEAL)

    # Pulse / upward rhythm chevron line (matching ProductMark)
    w = max(4, int(s * 0.08))
    pts = [
        (int(s * 0.22), int(s * 0.56)),
        (int(s * 0.38), int(s * 0.56)),
        (int(s * 0.48), int(s * 0.32)),
        (int(s * 0.60), int(s * 0.68)),
        (int(s * 0.70), int(s * 0.44)),
        (int(s * 0.78), int(s * 0.44)),
    ]
    d.line(pts, fill=WHITE, width=w, joint="curve")
    for p in (pts[0], pts[-1]):
        r = w // 2
        d.ellipse([p[0] - r, p[1] - r, p[0] + r, p[1] + r], fill=WHITE)
    return img.resize((px, px), Image.Resampling.LANCZOS)

for folder, px in SIZES.items():
    out_dir = os.path.join(base, folder)
    os.makedirs(out_dir, exist_ok=True)
    make_icon(px).save(os.path.join(out_dir, "ic_launcher.png"), optimize=True)

print("Generated ChadRoutine launcher icons for all densities.")
