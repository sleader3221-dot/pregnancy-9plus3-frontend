"""Extracts app artwork from the Phase-1 deck into assets/images/.

The deck's own images are the source of the app's character art:
  * image1.png (slide 1): the mother-and-child cover photo and its seven
    glowing feature icons (calendar, stethoscope, baby, nutrition, growth,
    vaccine, heart).
  * image2.png (slide 2) / image3.png (slide 19): the app mock-ups, from which
    the mother-and-baby emblem and the baby-in-womb illustration are taken.

All people shown are illustrations; no real personal data (rule S7).

Usage:  python tool/extract_deck_art.py
Needs:  Pillow
"""

from __future__ import annotations

import io
import pathlib
import zipfile

from PIL import Image, ImageDraw, ImageFilter

ROOT = pathlib.Path(__file__).resolve().parent.parent
DECK = ROOT / "design/source/Pregnancy_9plus3_HealthHack_Phase1_Presentation.pptx"
OUT = ROOT / "assets/images"

# Tight boxes inside each glowing tile of the slide-1 photo (image1.png).
ICONS = {
    "calendar": (684, 132, 816, 264),
    "stethoscope": (646, 310, 776, 438),
    "baby": (1326, 126, 1462, 262),
    "nutrition": (1396, 278, 1526, 408),
    "growth": (1343, 425, 1471, 551),
    "vaccine": (1243, 556, 1365, 670),
    "heart": (948, 612, 1084, 744),
}
ICON_SIZE = 192


def _load(z: zipfile.ZipFile, name: str) -> Image.Image:
    return Image.open(io.BytesIO(z.read(f"ppt/media/{name}"))).convert("RGB")


def _rounded_mask(size: int, inset: int, radius: int) -> Image.Image:
    scale = 4
    big = Image.new("L", (size * scale, size * scale), 0)
    ImageDraw.Draw(big).rounded_rectangle(
        (inset * scale, inset * scale, (size - inset) * scale, (size - inset) * scale),
        radius=radius * scale,
        fill=255,
    )
    return big.resize((size, size), Image.LANCZOS)


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(DECK) as z:
        cover = _load(z, "image1.png")
        welcome = _load(z, "image2.png")
        home = _load(z, "image3.png")

    mask = _rounded_mask(ICON_SIZE, 6, 46)
    for name, box in ICONS.items():
        tile = cover.crop(box).resize((ICON_SIZE, ICON_SIZE), Image.LANCZOS)
        tile = tile.convert("RGBA")
        tile.putalpha(mask)
        tile.save(OUT / f"icon_{name}.png", optimize=True)

    hero = cover.crop((90, 0, 1640, 941)).resize((1240, 753), Image.LANCZOS)
    hero.save(OUT / "hero_family.jpg", quality=86, optimize=True, progressive=True)

    baby = home.crop((250, 160, 420, 350)).resize((340, 380), Image.LANCZOS)
    baby = baby.filter(ImageFilter.UnsharpMask(radius=2, percent=60, threshold=2))
    baby = baby.convert("RGBA")
    feather = Image.new("L", baby.size, 0)
    ImageDraw.Draw(feather).ellipse((18, 14, baby.width - 18, baby.height - 14), fill=255)
    baby.putalpha(feather.filter(ImageFilter.GaussianBlur(16)))
    baby.save(OUT / "baby_womb.png", optimize=True)

    # Emblem: key out the flat pink background of the welcome mock-up.
    logo = welcome.crop((195, 72, 380, 248)).resize((370, 352), Image.LANCZOS)
    logo = logo.convert("RGBA")
    px = logo.load()
    bg = px[4, 4]
    for y in range(logo.height):
        for x in range(logo.width):
            r, g, b, _ = px[x, y]
            d = abs(r - bg[0]) + abs(g - bg[1]) + abs(b - bg[2])
            alpha = 0 if d < 18 else 255 if d > 60 else int((d - 18) / 42 * 255)
            px[x, y] = (r, g, b, alpha)
    logo.save(OUT / "logo_mother_baby.png", optimize=True)
    print(f"wrote artwork to {OUT}")


if __name__ == "__main__":
    main()
