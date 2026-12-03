"""Generate every platform icon from the 1024 px masters in assets/branding."""
import glob
import os
import sys

from PIL import Image

app = sys.argv[1]
B = os.path.join(app, "assets", "branding")
full = Image.open(os.path.join(B, "icon_full.png")).convert("RGBA")
rounded = Image.open(os.path.join(B, "icon_round.png")).convert("RGBA")  # circle
maskable = Image.open(os.path.join(B, "icon_maskable.png")).convert("RGBA")
fg = Image.open(os.path.join(B, "adaptive_foreground.png")).convert("RGBA")
bg = Image.open(os.path.join(B, "adaptive_background.png")).convert("RGBA")


def put(img, size, path, rgb=False):
    out = img.resize((size, size), Image.LANCZOS)
    if rgb:  # iOS icons must not have transparency
        out = out.convert("RGB")
    os.makedirs(os.path.dirname(path), exist_ok=True)
    out.save(path, optimize=True)
    return path


made = []
# ---- Android: legacy icon + adaptive (foreground / background / monochrome) ----
res = os.path.join(app, "android", "app", "src", "main", "res")
for dens, legacy, adaptive in [("mdpi", 48, 108), ("hdpi", 72, 162), ("xhdpi", 96, 216),
                               ("xxhdpi", 144, 324), ("xxxhdpi", 192, 432)]:
    d = os.path.join(res, f"mipmap-{dens}")
    made.append(put(rounded, legacy, os.path.join(d, "ic_launcher.png")))
    made.append(put(fg, adaptive, os.path.join(d, "ic_launcher_foreground.png")))
    made.append(put(bg, adaptive, os.path.join(d, "ic_launcher_background.png")))
anydpi = os.path.join(res, "mipmap-anydpi-v26")
os.makedirs(anydpi, exist_ok=True)
with open(os.path.join(anydpi, "ic_launcher.xml"), "w", encoding="utf-8") as f:
    f.write('''<?xml version="1.0" encoding="utf-8"?>
<!-- Android 8+ adaptive icon (Fish Fresh). The launcher crops it to its own shape. -->
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@mipmap/ic_launcher_background"/>
    <foreground android:drawable="@mipmap/ic_launcher_foreground"/>
    <monochrome android:drawable="@mipmap/ic_launcher_foreground"/>
</adaptive-icon>
''')
made.append(os.path.join(anydpi, "ic_launcher.xml"))

# ---- Web ----
web = os.path.join(app, "web")
made.append(put(rounded, 64, os.path.join(web, "favicon.png")))
made.append(put(rounded, 192, os.path.join(web, "icons", "Icon-192.png")))
made.append(put(rounded, 512, os.path.join(web, "icons", "Icon-512.png")))
made.append(put(maskable, 192, os.path.join(web, "icons", "Icon-maskable-192.png")))
made.append(put(maskable, 512, os.path.join(web, "icons", "Icon-maskable-512.png")))

# ---- iOS (same sizes as the existing files, no transparency) ----
for p in glob.glob(os.path.join(app, "ios", "Runner", "Assets.xcassets", "AppIcon.appiconset", "*.png")):
    made.append(put(full, Image.open(p).size[0], p, rgb=True))

# ---- macOS (round icon with the standard margin) ----
mac_tile = Image.new("RGBA", (1024, 1024), (0, 0, 0, 0))
mac_tile.paste(rounded.resize((824, 824), Image.LANCZOS), (100, 100))
for p in glob.glob(os.path.join(app, "macos", "Runner", "Assets.xcassets", "AppIcon.appiconset", "*.png")):
    made.append(put(mac_tile, Image.open(p).size[0], p))

# ---- Windows ----
ico = os.path.join(app, "windows", "runner", "resources", "app_icon.ico")
rounded.save(ico, sizes=[(16, 16), (24, 24), (32, 32), (48, 48), (64, 64), (128, 128), (256, 256)])
made.append(ico)

# ---- loading screens: just the fish, trimmed to its edges ----
fish = Image.open(os.path.join(B, "fish_only.png")).convert("RGBA")
fish = fish.crop(fish.getbbox())


def put_fish(width, path):
    h = round(fish.height * width / fish.width)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    fish.resize((width, h), Image.LANCZOS).save(path, optimize=True)
    return path


fish_shadow = Image.open(os.path.join(B, "fish_only_shadow.png")).convert("RGBA")
fish_shadow = fish_shadow.crop(fish_shadow.getbbox())
fish_shadow.resize((480, round(fish_shadow.height * 480 / fish_shadow.width)), Image.LANCZOS).save(
    os.path.join(res, "drawable-nodpi", "launch_fish.png"), optimize=True)
made.append(os.path.join(res, "drawable-nodpi", "launch_fish.png"))

# ---- loading-screen layers: same crop as the whole fish so they stack ----
full_fish = Image.open(os.path.join(B, "fish_only.png")).convert("RGBA")
box = full_fish.getbbox()
LAYER_W = 280  # shown at 140 px (2x for sharp screens)
for part in ("tail", "body", "eye", "mouth"):
    layer = Image.open(os.path.join(B, f"layer_{part}.png")).convert("RGBA").crop(box)
    h = round(layer.height * LAYER_W / layer.width)
    out = os.path.join(web, "icons", f"fish_{part}.png")
    layer.resize((LAYER_W, h), Image.LANCZOS).save(out, optimize=True)
    made.append(out)
# pivot points for the CSS animations, as % of the layer box
side = 1024 * 0.98
off = (1024 - side) / 2
for name, (ux, uy) in {"tail joint": (0.33, 0.49), "eye": (0.785, 0.425), "mouth": (0.885, 0.535)}.items():
    px, py = off + ux * side, off + uy * side
    print(f"  {name}: {100 * (px - box[0]) / (box[2] - box[0]):.1f}% {100 * (py - box[1]) / (box[3] - box[1]):.1f}%")

# ---- in-app logo (Home app bar) ----
made.append(put(rounded, 192, os.path.join(B, "app_logo.png")))

print(len(made), "icon files written")
