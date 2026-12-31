import os
from PIL import Image, ImageDraw

OUT_DIRS = {
    "mipmap-mdpi": 48,
    "mipmap-hdpi": 72,
    "mipmap-xhdpi": 96,
    "mipmap-xxhdpi": 144,
    "mipmap-xxxhdpi": 192,
}

# Light identity: deep fresh green (#1E6B45) rounded square + crisp white pulse mark
BG_COLOR = (30, 107, 69, 255)
MARK_COLOR = (255, 255, 255, 255)


def make_icon(size: int) -> Image.Image:
    scale = 4
    s = size * scale
    img = Image.new("RGBA", (s, s), (0, 0, 0, 0))
    draw = ImageDraw.Draw(img)

    radius = int(s * 0.22)
    draw.rounded_rectangle([0, 0, s - 1, s - 1], radius=radius, fill=BG_COLOR)

    pts = [
        (s * 0.20, s * 0.66),
        (s * 0.36, s * 0.44),
        (s * 0.50, s * 0.56),
        (s * 0.68, s * 0.32),
        (s * 0.80, s * 0.38),
    ]
    stroke = max(4, int(s * 0.085))
    draw.line(pts, fill=MARK_COLOR, width=stroke, joint="curve")
    for x, y in pts:
        r = stroke * 0.48
        draw.ellipse([x - r, y - r, x + r, y + r], fill=MARK_COLOR)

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
