import os
from PIL import Image, ImageDraw

OUT_DIRS = {
    "mipmap-mdpi": 48,
    "mipmap-hdpi": 72,
    "mipmap-xhdpi": 96,
    "mipmap-xxhdpi": 144,
    "mipmap-xxxhdpi": 192,
}

# Dark-lime identity: neutral dark #0D0D0D ground + #B6F26D lime pulse mark
BG_COLOR = (13, 13, 13, 255)
BORDER_COLOR = (42, 42, 42, 255)
LIME_COLOR = (182, 242, 109, 255)


def make_icon(size: int) -> Image.Image:
    scale = 4
    s = size * scale
    img = Image.new("RGBA", (s, s), (0, 0, 0, 0))
    draw = ImageDraw.Draw(img)

    radius = int(s * 0.22)
    draw.rounded_rectangle([0, 0, s - 1, s - 1], radius=radius, fill=BG_COLOR, outline=BORDER_COLOR, width=max(2, s // 48))

    # Crisp geometric pulse/trend mark (matches ProductMark)
    pts = [
        (s * 0.20, s * 0.66),
        (s * 0.36, s * 0.44),
        (s * 0.50, s * 0.56),
        (s * 0.68, s * 0.32),
        (s * 0.80, s * 0.38),
    ]
    stroke = max(4, int(s * 0.085))
    draw.line(pts, fill=LIME_COLOR, width=stroke, joint="curve")
    for x, y in pts:
        r = stroke * 0.48
        draw.ellipse([x - r, y - r, x + r, y + r], fill=LIME_COLOR)

    return img.resize((size, size), Image.Resampling.LANCZOS)


def main() -> None:
    base = os.path.join("android", "app", "src", "main", "res")
    for folder, px in OUT_DIRS.items():
        path = os.path.join(base, folder, "ic_launcher.png")
        os.makedirs(os.path.dirname(path), exist_ok=True)
        make_icon(px).save(path, "PNG")
        print(f"Saved {path} ({px}x{px})")


if __name__ == "__main__":
    main()
