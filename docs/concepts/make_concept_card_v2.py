from PIL import Image, ImageChops, ImageDraw, ImageFont
def crop(p, pad=12):
    im = Image.open(p).convert("RGB"); bg = Image.new("RGB", im.size, im.getpixel((2, 2)))
    b = ImageChops.difference(im, bg).getbbox(); return im.crop((max(b[0]-pad,0), max(b[1]-pad,0), min(b[2]+pad,im.width), min(b[3]+pad,im.height)))
F = lambda px, b=False: ImageFont.truetype("/usr/share/fonts/truetype/dejavu/DejaVuSans%s.ttf" % ("-Bold" if b else ""), px)
iso = crop("/tmp/ctx_iso.png"); close = Image.open("/tmp/ctx_close.png").convert("RGB")
s1 = crop("/tmp/sec_groove.png"); s2 = crop("/tmp/sec_win.png")
W = 1800; LW = 1000; RW = 760
iso = iso.resize((LW, int(iso.height * LW / iso.width)), Image.LANCZOS)
close = close.resize((LW, int(close.height * LW / close.width)), Image.LANCZOS).crop((0, 60, LW, 60 + 560))
s1 = s1.resize((RW, int(s1.height * RW / s1.width)), Image.LANCZOS)
s2 = s2.resize((RW, int(s2.height * RW / s2.width)), Image.LANCZOS)
lines = ["1  Holding: gravity only. Each slide leans 12 deg in the groove and can rock forward",
         "   about 9-10 deg before the front rail stops it; it comes out only when lifted.",
         "2  What the slide feels: its back face rests on the back rail over the bottom 8 mm",
         "   (except at the windows); its bottom edge stands on the groove floor. The front",
         "   face touches nothing - put the slides in with the film facing the front.",
         "3  Failure: the full rack (133 g with 10 slides) tips over when a slide top is pushed",
         "   with 0.7 N front or back, 1.4 N sideways. Stand it with its back against the wall.",
         "   Rack 84 g, 3 h 0 min on an MK4S (rough slice)."]
top = 150
y_close = top + iso.height + 46
y_txt = y_close + close.height + 30
H = max(top + s1.height + s2.height + 40, y_txt + 50 + 38 * len(lines)) + 20
card = Image.new("RGB", (W, H), "white"); d = ImageDraw.Draw(card)
d.text((30, 18), "Concept v2: one long slanting groove per row, 10 slides, one printed part with a drip tray", font=F(35, True), fill="#1d3557")
d.text((30, 70), "As the catalogue rack: the slides stand side by side on their short end anywhere along the groove, leaning 12 deg.", font=F(25), fill="#333")
d.text((30, 104), "Small arched windows at the groove floor let the rinse water run out of the groove into the tray.", font=F(25), fill="#333")
card.paste(iso, (10, top))
d.text((30, top + iso.height + 6), "174 x 88 x 17 mm - grooves 150 mm - slides 83 mm tall - cut corner = front left", font=F(22), fill="#444")
card.paste(close, (10, y_close))
d.text((30, y_close + close.height - 40), "Close-up: groove, slides and the drain windows (12 per groove)", font=F(22, True), fill="#1d3557")
card.paste(s1, (LW + 25, top)); card.paste(s2, (LW + 25, top + s1.height + 20))
d.text((30, y_txt), "Three numbers (from the model and a rough slice)", font=F(25, True), fill="#222")
for i, ln in enumerate(lines):
    d.text((30, y_txt + 46 + 38 * i), ln, font=F(23), fill="#333")
card.save("img/Concept card v2 - continuous groove.png"); print(card.size)
card.resize((W // 2, H // 2)).save("/tmp/check_card2.png")
