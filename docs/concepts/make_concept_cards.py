"""Concept cards A/B/C: OpenSCAD iso render (cropped) + true-scale section drawn with matplotlib + caption."""
import math
import numpy as np
from PIL import Image, ImageDraw, ImageFont, ImageChops
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Polygon, Rectangle, FancyArrowPatch

RACK = "#e9e8e2"; RACK_EDGE = "#6b6b66"; CUT = "#c9c7bd"
GLASS = "#a9cdee"; GLASS_EDGE = "#4a7fb0"; THICK = "#7a2f7a"; THIN = "#c983c0"; FROST = "#f4f4f4"
CONTACT = "#d62828"; PAPER = "#ffffff"; DRIP = "#7a2f7a"

def crop(path, pad=30):
    im = Image.open(path).convert("RGB")
    bg = Image.new("RGB", im.size, im.getpixel((2, 2)))
    bbox = ImageChops.difference(im, bg).getbbox()
    im = im.crop((max(bbox[0]-pad, 0), max(bbox[1]-pad, 0), min(bbox[2]+pad, im.width), min(bbox[3]+pad, im.height)))
    return im

def poly(ax, pts, fc, ec=RACK_EDGE, lw=1.2, z=1, hatch=None):
    ax.add_patch(Polygon(pts, closed=True, fc=fc, ec=ec, lw=lw, zorder=z, hatch=hatch))

def rot(pts, ang_deg, origin):
    a = math.radians(ang_deg); c, s = math.cos(a), math.sin(a)
    ox, oy = origin
    return [(ox + (x-ox)*c - (y-oy)*s, oy + (x-ox)*s + (y-oy)*c) for x, y in pts]

def note(ax, text, xy, xytext, color="#222222"):
    ax.annotate(text, xy=xy, xytext=xytext, fontsize=10.5, color=color, ha="center", va="center",
                arrowprops=dict(arrowstyle="-|>", color=color, lw=1.3, shrinkA=2, shrinkB=2), zorder=10)

def setup(title):
    fig, ax = plt.subplots(figsize=(5.2, 5.2), dpi=150)
    ax.set_aspect("equal"); ax.axis("off")
    ax.set_title(title, fontsize=12, color="#333333")
    return fig, ax

# ---------------- A: section through one slot (both side walls cut through the slot) ----------------
def section_A(out):
    fig, ax = setup("A - section through one slot (true scale)")
    ax.add_patch(Rectangle((-45, -2), 90, 2, fc=PAPER, ec="#999999", lw=0.8, zorder=0))
    ax.text(34, -11, "paper towel or\nblotting paper", ha="center", fontsize=9.5, color="#555555")
    for s in (1, -1):
        w = [(10.5, 0), (32, 0), (18, 28), (14.6, 28), (13.5, 26.9), (13.5, 4), (10.5, 4)]
        poly(ax, [(s*x, y) for x, y in w], CUT, z=2)
    # slide (seen face-on in this cut), bottom corners on the slot floors
    poly(ax, [(-13, 4), (13, 4), (13, 80), (-13, 80)], GLASS, GLASS_EDGE, z=3)
    poly(ax, [(-13, 60), (13, 60), (13, 80), (-13, 80)], FROST, GLASS_EDGE, z=4)
    ax.add_patch(matplotlib.patches.Circle((0, 20), 6, fc=THICK, ec="none", zorder=4))
    ax.add_patch(matplotlib.patches.Ellipse((0, 40), 15, 24, fc=THIN, ec="none", zorder=4))
    # contact: the outer strip of each long edge inside the slot + the bottom corners
    for s in (1, -1):
        ax.add_patch(Rectangle((min(s*10.5, s*13), 4), 2.5, 24, fc="none", ec=CONTACT, lw=2.2, hatch="////", zorder=5))
    note(ax, "the slide touches\nonly its 2 long edges\n(outer 2.5 mm)\nand 2 bottom corners", (12.5, 18), (42, 58), CONTACT)
    note(ax, "films touch\nnothing", (-4, 24), (-40, 58), "#7a2f7a")
    for x in (-5, 0, 5):
        ax.add_patch(FancyArrowPatch((x, 3.2), (x, 0.3), arrowstyle="-|>", mutation_scale=9, color=DRIP, lw=1.2, zorder=6))
    note(ax, "open bottom:\ndrips onto the paper", (-4, 1.2), (-30, -9), DRIP)
    ax.text(0, 84, "slide 26 mm", ha="center", fontsize=9.5, color=GLASS_EDGE)
    ax.set_xlim(-60, 60); ax.set_ylim(-16, 90)
    fig.savefig(out, bbox_inches="tight", facecolor="white"); plt.close(fig)

# ---------------- B: section across the ridge ----------------
def section_B(out):
    fig, ax = setup("B - section across the two rows")
    lean = 12; rb = 3 + 28*math.tan(math.radians(lean))
    ax.add_patch(Rectangle((-48, -2), 96, 2, fc=PAPER, ec="#999999", lw=0.8, zorder=0))
    poly(ax, [(-36, 0), (36, 0), (36, 4), (-36, 4)], CUT, z=2)
    poly(ax, [(-rb, 4), (rb, 4), (3, 32), (-3, 32)], CUT, z=2)
    for s in (1, -1):
        lip_y = s*(rb + 1.4 + 2.5)
        poly(ax, [(lip_y - 1.25, 4), (lip_y + 1.25, 4), (lip_y + 1.25, 6.5), (lip_y - 1.25, 6.5)], CUT, z=2)
        # slide: 1 mm thick bar, bottom inner corner at the ridge foot, leaning outward
        base = (s*(rb + 0.05) + s*0.5, 4)
        bar = [(base[0] - 0.5, 4), (base[0] + 0.5, 4), (base[0] + 0.5, 80), (base[0] - 0.5, 80)]
        bar = rot(bar, -s*lean, base)
        poly(ax, bar, GLASS, GLASS_EDGE, z=3)
        film = rot([(base[0] + s*0.5, 14), (base[0] + s*1.6, 14), (base[0] + s*1.6, 26), (base[0] + s*0.5, 26)], -s*lean, base)
        poly(ax, film, THICK, "none", z=4)
        cont = rot([(base[0] - s*0.5, 4.5), (base[0] - s*1.8, 4.5), (base[0] - s*1.8, 31), (base[0] - s*0.5, 31)], -s*lean, base)
        poly(ax, cont, "none", CONTACT, lw=2.0, z=5, hatch="////")
    note(ax, "back face rests\non the ridge", (-6, 22), (-30, 52), CONTACT)
    note(ax, "film side\nfaces out and down", (14, 20), (32, 52), THICK)
    note(ax, "a slide put in the wrong way round\nhas its film on the ridge", (-3, 30), (0, 88), "#444444")
    ax.set_xlim(-48, 48); ax.set_ylim(-5, 96)
    fig.savefig(out, bbox_inches="tight", facecolor="white"); plt.close(fig)

# ---------------- C: section through the bar and one slide ----------------
def section_C(out):
    fig, ax = setup("C - section through the bar")
    lean = 10; g = 10
    ax.add_patch(Rectangle((-38, -2), 76, 2, fc=PAPER, ec="#999999", lw=0.8, zorder=0))
    poly(ax, [(-25, 0), (25, 0), (25, 4), (-25, 4)], CUT, z=2)
    # ridge with a slanted groove 2 mm wide, 10 mm deep
    top = 30; bot = top - g
    gr = rot([(-1, bot), (1, bot), (1, top + 5), (-1, top + 5)], lean, (0, bot))
    ridge = [(-6, 0), (6, 0), (6, top), (-6, top)]
    from shapely.geometry import Polygon as SP
    sec = SP(ridge).difference(SP(gr))
    geoms = [sec] if sec.geom_type == "Polygon" else list(sec.geoms)
    for gm in geoms:
        poly(ax, list(gm.exterior.coords), CUT, z=2)
    base = (0, bot)
    bar = rot([(-0.5, bot), (0.5, bot), (0.5, bot + 76), (-0.5, bot + 76)], lean, base)
    poly(ax, bar, GLASS, GLASS_EDGE, z=3)
    film = rot([(-0.5, bot + 10), (-1.6, bot + 10), (-1.6, bot + 22), (-0.5, bot + 22)], lean, base)
    poly(ax, film, THICK, "none", z=4)
    for s in (-1, 1):
        cont = rot([(s*0.5, bot), (s*1.9, bot), (s*1.9, top), (s*0.5, top)], lean, base)
        poly(ax, cont, "none", CONTACT, lw=2.0, z=5, hatch="////")
    note(ax, "the groove holds both faces\nover the bottom 10 mm;\nits edge meets the thick film\n(WHO: never scrape it)", (2, 26), (24, 64), CONTACT)
    note(ax, "thick film", (-5, 37), (-24, 50), THICK)
    ax.set_xlim(-38, 48); ax.set_ylim(-5, 100)
    fig.savefig(out, bbox_inches="tight", facecolor="white"); plt.close(fig)

section_A("sec_A.png"); section_B("sec_B.png"); section_C("sec_C.png")

def font(px, bold=False):
    name = "DejaVuSans-Bold.ttf" if bold else "DejaVuSans.ttf"
    return ImageFont.truetype(f"/usr/share/fonts/truetype/dejavu/{name}", px)

CARDS = {
    "A": ("A   Edge-held rack   (recommended)",
          ["1 printed part, about 130 x 64 x 28 mm, no hardware",
           "10 slides stand on their short end, 12 mm apart, leaning 10 deg",
           "Slotted side walls hold only the 2 long edges and the bottom corners",
           "Open bottom: rinse water drips onto paper, nothing pools in the plastic"]),
    "B": ("B   Twin-row A-frame",
          ["1 printed part, about 160 x 72 x 32 mm, no hardware",
           "2 rows of 5 slides lean outward 12 deg, film side out and down (WHO)",
           "The back face of each slide rests on the central ridge",
           "Slides stand in a line, so each face is easy to grip"]),
    "C": ("C   Copy of the catalogue rack (UNICAT picture)",
          ["2 printed halves + 4 kit M3 bolts, about 270 x 50 x 30 mm",
           "10 slides in a line in one slanting groove, leaning 10 deg",
           "Longer than the 200 mm print limit, so it is split in two",
           "The groove grips both faces at the bottom end, next to the thick film"]),
}

for key, (title, lines) in CARDS.items():
    iso = crop(f"iso_{key}.png"); sec = crop(f"sec_{key}.png", pad=10)
    H = 760
    iso = iso.resize((int(iso.width * H / iso.height), H), Image.LANCZOS)
    if iso.width > 1050:
        iso = iso.resize((1050, int(iso.height * 1050 / iso.width)), Image.LANCZOS)
    sec = sec.resize((int(sec.width * H / sec.height), H), Image.LANCZOS)
    W = iso.width + sec.width + 60
    head = 70 + 40 * len(lines) + 20
    card = Image.new("RGB", (W, head + H + 20), "white")
    d = ImageDraw.Draw(card)
    d.text((30, 22), title, font=font(40, True), fill="#1d3557" if key == "A" else "#333333")
    for i, ln in enumerate(lines):
        d.text((34, 82 + 40*i), "-  " + ln, font=font(28), fill="#333333")
    card.paste(iso, (20, head + (H - iso.height)//2))
    card.paste(sec, (iso.width + 40, head))
    d.line([(iso.width + 30, head + 10), (iso.width + 30, head + H - 10)], fill="#dddddd", width=2)
    card.save(f"concept_{key}.png")
    print(key, card.size)
