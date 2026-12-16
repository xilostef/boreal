"""Draws the Boreal logo (night sky, aurora ribbons, snowy peak) and writes every
icon size the Firefox branding folder needs.

Usage: python make_icons.py <output-branding-dir>
"""
import math
import sys
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter

S = 1024  # master size


def lerp(a, b, t):
    return tuple(int(a[i] + (b[i] - a[i]) * t) for i in range(len(a)))


def master():
    img = Image.new("RGBA", (S, S), (0, 0, 0, 0))

    # Night-sky disc with vertical gradient
    sky = Image.new("RGBA", (S, S))
    top, bottom = (10, 16, 42), (28, 46, 98)
    px = sky.load()
    for y in range(S):
        c = lerp(top, bottom, y / S) + (255,)
        for x in range(S):
            px[x, y] = c
    mask = Image.new("L", (S, S), 0)
    ImageDraw.Draw(mask).ellipse((24, 24, S - 24, S - 24), fill=255)
    img.paste(sky, (0, 0), mask)

    # Aurora ribbons: blurred wavy bands, clipped to the disc
    aurora = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    bands = [
        ((92, 242, 176), 330, 70, 0.0),
        ((60, 200, 224), 410, 55, 1.3),
        ((154, 124, 255), 480, 40, 2.4),
    ]
    for color, base_y, thick, phase in bands:
        layer = Image.new("RGBA", (S, S), (0, 0, 0, 0))
        d = ImageDraw.Draw(layer)
        for x in range(0, S, 4):
            y = base_y + 70 * math.sin(x / 170 + phase) - 0.12 * x
            for k in range(int(thick)):
                a = int(200 * (1 - k / thick) ** 1.6)
                d.line([(x, y - k * 2.2), (x + 4, y - k * 2.2)], fill=color + (a,), width=3)
        aurora = Image.alpha_composite(aurora, layer.filter(ImageFilter.GaussianBlur(10)))
    clipped = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    clipped.paste(aurora, (0, 0), mask)
    img = Image.alpha_composite(img, clipped)

    # Stars
    d = ImageDraw.Draw(img)
    for sx, sy, r in [(250, 220, 7), (720, 180, 9), (820, 330, 5), (380, 150, 5), (600, 260, 4)]:
        d.ellipse((sx - r, sy - r, sx + r, sy + r), fill=(235, 245, 255, 255))

    # Snowy peaks, clipped to the disc
    peaks = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    pd = ImageDraw.Draw(peaks)
    pd.polygon([(60, 900), (330, 560), (470, 700), (640, 470), (980, 900)], fill=(232, 242, 255, 255))
    pd.polygon([(640, 470), (700, 560), (660, 545), (620, 600), (600, 525)], fill=(255, 255, 255, 255))
    pd.polygon([(470, 700), (640, 470), (600, 525), (540, 640)], fill=(190, 210, 240, 255))
    pd.rectangle((0, 860, S, S), fill=(232, 242, 255, 255))
    clipped = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    clipped.paste(peaks, (0, 0), mask)
    img = Image.alpha_composite(img, clipped)

    # Thin bright rim
    ImageDraw.Draw(img).ellipse((24, 24, S - 24, S - 24), outline=(150, 230, 230, 160), width=10)
    return img


def main(out):
    out = Path(out)
    (out / "content").mkdir(parents=True, exist_ok=True)
    logo = master()
    size = lambda n: logo.resize((n, n), Image.LANCZOS)

    for n in (16, 22, 24, 32, 48, 64, 128, 256):
        size(n).save(out / f"default{n}.png")
    for name, n in [
        ("content/about-logo.png", 192),
        ("content/about-logo@2x.png", 384),
        ("content/about-logo-private.png", 192),
        ("content/about-logo-private@2x.png", 384),
        ("VisualElements_70.png", 70),
        ("VisualElements_150.png", 150),
        ("PrivateBrowsing_70.png", 70),
        ("PrivateBrowsing_150.png", 150),
    ]:
        size(n).save(out / name)

    ico_sizes = [(16, 16), (24, 24), (32, 32), (48, 48), (64, 64), (128, 128), (256, 256)]
    for name in ("firefox.ico", "document.ico", "pbmode.ico", "newwindow.ico",
                 "newtab.ico", "document_pdf.ico", "firefox64.ico"):
        size(256).save(out / name, sizes=ico_sizes)
    size(512).save(out / "boreal-logo-512.png")

    # Backgrounds: about dialog and installer bitmaps keep their original sizes
    for name, mode in [("content/about.png", "RGBA"), ("background.png", "RGBA"),
                       ("wizHeader.bmp", "RGB"), ("wizHeaderRTL.bmp", "RGB"),
                       ("wizWatermark.bmp", "RGB")]:
        p = out / name
        if p.exists():
            with Image.open(p) as old:
                w, h = old.size
            backdrop(w, h, logo).convert(mode).save(p)


def backdrop(w, h, logo):
    """Night-sky panel with a soft aurora band and a small logo."""
    img = Image.new("RGBA", (w, h))
    px = img.load()
    for y in range(h):
        c = lerp((8, 12, 26), (22, 34, 74), y / max(h - 1, 1)) + (255,)
        for x in range(w):
            px[x, y] = c
    band = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    d = ImageDraw.Draw(band)
    for x in range(w):
        t = x / max(w - 1, 1)
        col = lerp((92, 242, 176), (154, 124, 255), t)
        y = h * 0.35 + h * 0.12 * math.sin(t * 5)
        d.line([(x, y - h * 0.08), (x, y + h * 0.08)], fill=col + (90,))
    img = Image.alpha_composite(img, band.filter(ImageFilter.GaussianBlur(max(2, h // 20))))
    n = int(min(w, h) * 0.45)
    if n >= 16:
        small = logo.resize((n, n), Image.LANCZOS)
        img.alpha_composite(small, ((w - n) // 2, (h - n) // 2))
    return img


if __name__ == "__main__":
    main(sys.argv[1])
