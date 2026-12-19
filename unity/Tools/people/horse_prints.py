"""Original rearing-horse and horse-head silhouettes (drawn here, no third-party art) for the tee and sweater prints."""
from PIL import Image, ImageDraw, ImageFilter

REARING = [(14,20),(16,25),(21,27),(27,25),(31,30),(37,42),(40,50),(31,55),(33,64),(31,68),(35,69),(37,64),
           (35,57),(45,56),(38,64),(41,72),(39,76),(43,77),(45,72),(42,65),(49,61),(56,62),(63,66),(64,72),
           (66,84),(62,94),(60,98),(67,98),(68,94),(72,84),(76,68),(78,74),(80,86),(78,95),(84,96),(85,93),
           (85,84),(82,64),(80,56),(88,62),(94,74),(92,82),(88,76),(84,64),(79,52),(76,46),(62,38),(50,28),
           (44,18),(40,10),(41,4),(38,9),(36,3),(34,10),(26,12),(18,15)]
HEAD = [(30,90),(34,62),(30,50),(20,42),(10,40),(6,34),(10,28),(24,20),(34,10),(36,2),(40,10),(44,4),(46,14),
        (58,24),(66,40),(70,60),(72,90)]


def smooth(poly, it=2):
    """Chaikin corner cutting for an organic outline."""
    for _ in range(it):
        out = []
        for i in range(len(poly)):
            (x0, y0), (x1, y1) = poly[i], poly[(i + 1) % len(poly)]
            out += [(0.75 * x0 + 0.25 * x1, 0.75 * y0 + 0.25 * y1), (0.25 * x0 + 0.75 * x1, 0.25 * y0 + 0.75 * y1)]
        poly = out
    return poly


def draw(poly, size, color, bg=(0, 0, 0, 0), scale=1.0):
    poly = smooth(poly)
    big = size * 4
    im = Image.new('RGBA', (big, big), bg)
    d = ImageDraw.Draw(im)
    pts = [((x / 100 - 0.5) * scale * big + big / 2, (y / 100 - 0.5) * scale * big + big / 2) for x, y in poly]
    d.polygon(pts, fill=color)
    return im.resize((size, size), Image.LANCZOS)


if __name__ == '__main__':
    import sys
    a = draw(REARING, 512, (60, 40, 25, 255), (240, 236, 228, 255))
    b = draw(HEAD, 512, (60, 40, 25, 255), (240, 236, 228, 255))
    s = Image.new('RGBA', (1024, 512)); s.paste(a, (0, 0)); s.paste(b, (512, 0)); s.convert('RGB').save(sys.argv[1])
