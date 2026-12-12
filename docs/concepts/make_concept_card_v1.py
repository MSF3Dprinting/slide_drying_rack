from PIL import Image, ImageChops, ImageDraw, ImageFont
def crop(p, pad=12):
    im = Image.open(p).convert("RGB"); bg = Image.new("RGB", im.size, im.getpixel((2, 2)))
    b = ImageChops.difference(im, bg).getbbox(); return im.crop((max(b[0]-pad,0), max(b[1]-pad,0), min(b[2]+pad,im.width), min(b[3]+pad,im.height)))
F = lambda px, b=False: ImageFont.truetype("/usr/share/fonts/truetype/dejavu/DejaVuSans%s.ttf" % ("-Bold" if b else ""), px)
iso = crop("/tmp/ctx_iso.png"); s1 = crop("/tmp/sec_x11.png"); s2 = crop("/tmp/sec_x0.png")
W = 1800; LW = 1000; RW = 760
iso = iso.resize((LW, int(iso.height * LW / iso.width)), Image.LANCZOS)
s1 = s1.resize((RW, int(s1.height * RW / s1.width)), Image.LANCZOS)
s2 = s2.resize((RW, int(s2.height * RW / s2.width)), Image.LANCZOS)
lines = ["1  Holding: gravity only. Each slide leans 12 deg on its 2 seats and can rock",
         "   forward about 9-10 deg before the front rail stops it - it stays leaning",
         "   back and comes out only when lifted.",
         "2  What the slide feels: only its 2 bottom corners - 4.5 mm of each long edge,",
         "   8 mm high. The middle 17 mm (both films) touches nothing, either way round.",
         "3  Failure: the full rack (114 g with 10 slides) tips over when a slide top is",
         "   pushed with 0.6 N front or back, 1.0 N sideways. Stand it with its back",
         "   against the wall. Rack 64 g, 2 h 19 min on an MK4S (rough slice)."]
top = 150
left_h = iso.height + 50 + 50 + 38 * len(lines)
H = top + max(left_h, s1.height + s2.height + 20) + 20
card = Image.new("RGB", (W, H), "white"); d = ImageDraw.Draw(card)
d.text((30, 18), "Concept: slide drying rack, 10 slides in 2 rows of 5, one printed part with a drip tray", font=F(36, True), fill="#1d3557")
d.text((30, 70), "Catalogue principle: each slide stands on its short end in a slanting groove, leaning 12 deg back.", font=F(25), fill="#333")
d.text((30, 104), "The groove is cut open between the posts, so the middle of every slide hangs over the tray and drips fall into it.", font=F(25), fill="#333")
card.paste(iso, (10, top))
y = top + iso.height + 8
d.text((30, y), "152 x 88 x 17 mm - slides stand 83 mm tall - cut corner = position 1 (front row, left)", font=F(22), fill="#444")
y += 50
d.text((30, y), "Three numbers (from the model and a rough slice)", font=F(25, True), fill="#222")
for i, ln in enumerate(lines):
    d.text((30, y + 46 + 38 * i), ln, font=F(24), fill="#333")
card.paste(s1, (LW + 25, top)); card.paste(s2, (LW + 25, top + s1.height + 20))
card.save("img/concept_card_v1.0.png"); print(card.size)
