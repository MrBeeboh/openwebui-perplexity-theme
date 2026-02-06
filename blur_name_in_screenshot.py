#!/usr/bin/env python3
"""
Blur the bottom-left area of a screenshot (avatar + name) and save the result.
Usage: python blur_name_in_screenshot.py <image_path> [output_path]
Example: python blur_name_in_screenshot.py screenshot.png screenshot_blurred.png
"""

import sys

try:
    from PIL import Image, ImageFilter
except ImportError:
    print("Install Pillow first: pip install Pillow")
    sys.exit(1)


def blur_region(img, x0, y0, x1, y1, radius=25):
    """Blur a rectangular region."""
    crop = img.crop((x0, y0, x1, y1))
    blurred = crop.filter(ImageFilter.GaussianBlur(radius=radius))
    img.paste(blurred, (x0, y0))
    return img


def blur_name_areas(img):
    """Blur bottom-left (sidebar avatar + name) and top-right (browser profile MB)."""
    w, h = img.size
    # Bottom-left: sidebar avatar + name
    blur_region(img, 0, int(h * 0.88), int(w * 0.35), h)
    # Top-right: browser chrome profile icon (MB)
    blur_region(img, int(w * 0.92), 0, w, int(h * 0.08), radius=20)
    return img


def main():
    if len(sys.argv) < 2:
        print(__doc__)
        sys.exit(1)
    path = sys.argv[1]
    out = sys.argv[2] if len(sys.argv) > 2 else path.replace(".png", "_blurred.png").replace(".jpg", "_blurred.jpg")
    img = Image.open(path).convert("RGB")
    blur_name_areas(img)
    img.save(out)
    print(f"Saved: {out}")


if __name__ == "__main__":
    main()
