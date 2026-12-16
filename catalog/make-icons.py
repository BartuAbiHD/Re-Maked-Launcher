"""Draws the original placeholder icons. Replace the PNGs with real art when available."""
from PIL import Image, ImageDraw

def base(color):
    im = Image.new("RGBA", (1024, 1024), (0, 0, 0, 0))
    ImageDraw.Draw(im).rounded_rectangle((32, 32, 991, 991), 220, fill=color)
    return im, ImageDraw.Draw(im)

def music():
    im, d = base((233, 64, 87))
    for x in (330, 650):
        d.ellipse((x - 130, 640, x + 70, 790), fill="white")
    d.rectangle((345, 300, 400, 715), fill="white")
    d.rectangle((665, 240, 720, 715), fill="white")
    d.polygon([(345, 300), (720, 230), (720, 360), (345, 430)], fill="white")
    return im

def chat():
    im, d = base((31, 160, 110))
    d.rounded_rectangle((220, 250, 804, 690), 150, fill="white")
    d.polygon([(330, 640), (270, 830), (500, 680)], fill="white")
    for x in (370, 512, 654):
        d.ellipse((x - 45, 425, x + 45, 515), fill=(31, 160, 110))
    return im

def launcher():
    im, d = base((91, 80, 214))
    for x, y in ((230, 230), (540, 230), (230, 540)):
        d.rounded_rectangle((x, y, x + 254, y + 254), 56, fill="white")
    d.polygon([(590, 540), (800, 667), (590, 794)], fill="white")
    return im
